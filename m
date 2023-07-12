From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless: fix json-encoded options
Date: Wed, 12 Jul 2023 14:51:03 +0000
Message-ID: <243084.patch.a41dfe24704b@nixpkgs.nixlore.dev>
In-Reply-To: <243084@nixpkgs.nixlore.dev>
References: <243084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243084/commits/a41dfe24704b6abef63a45aa888ecc67b012dd1f
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some paperless options (like PAPERLESS_CONSUMER_IGNORES) are taken
as JSON-encoded strings. Using regular double-quotes and then using
\-quoted double quotes within the JSON string works for the systemd
unit but not for the manage command.

With this combination we can actually use `toJSON` to write those
values without quoting hassle as a regular nix expression.

Includes a test that verifies we're getting this right for both ends.

Thanks: erikarvsted for even better quoting.
---
 nixos/modules/services/misc/paperless.nix |  8 +++++++-
 nixos/tests/paperless.nix                 | 14 ++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 8fe628a40880..70c355fa8c80 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -28,7 +28,7 @@ let
 
   manage =
     let
-      setupEnv = lib.concatStringsSep "\n" (mapAttrsToList (name: val: "export ${name}=\"${val}\"") env);
+      setupEnv = lib.concatStringsSep "\n" (mapAttrsToList (name: val: "export ${name}=${escapeShellArg val}") env);
     in
     pkgs.writeShellScript "manage" ''
       ${setupEnv}
@@ -180,6 +180,12 @@ in
 
         See [the documentation](https://paperless-ngx.readthedocs.io/en/latest/configuration.html)
         for available options.
+
+        Note that some options (like `PAPERLESS_CONSUMER_IGNORE_PATTERN`) have
+        JSON values. Use `builtins.toJSON` to ensure proper quoting:
+        ```nix
+        extraConfig.PAPERLESS_CONSUMER_IGNORE_PATTERN = builtins.toJSON [".DS_STORE/*" "desktop.ini"];
+        ```
       '';
       example = {
         PAPERLESS_OCR_LANGUAGE = "deu+eng";
diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index 7f36de4c29b7..928f9a15f6ba 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -7,6 +7,7 @@ import ./make-test-python.nix ({ lib, ... }: {
     services.paperless = {
       enable = true;
       passwordFile = builtins.toFile "password" "admin";
+      extraConfig.PAPERLESS_CONSUMER_IGNORE_PATTERN = builtins.toJSON [".DS_STORE/*" "desktop.ini"];
     };
   };
 
@@ -52,5 +53,18 @@ import ./make-test-python.nix ({ lib, ... }: {
 
         metadata = json.loads(machine.succeed("curl -u admin:admin -fs localhost:28981/api/documents/2/metadata/"))
         assert "original_checksum" in metadata
+
+    # Check that the management script still works and the JSON-encoded
+    # variable has been passed properly everywhere
+    with subtest("JSON encoding for systemd unit and manage command works"):
+        machine.succeed("/var/lib/paperless/paperless-manage document_exporter /tmp")
+
+        manage_encoding = machine.succeed("grep PAPERLESS_CONSUMER_IGNORE_PATTERN /var/lib/paperless/paperless-manage").strip()
+        manage_encoding = manage_encoding.strip()
+        assert """export PAPERLESS_CONSUMER_IGNORE_PATTERN='[".DS_STORE/*","desktop.ini"]'""" == manage_encoding, manage_encoding
+        systemd_encoding = machine.succeed("grep PAPERLESS_CONSUMER_IGNORE_PATTERN /etc/systemd/system/paperless-web.service")
+        systemd_encoding = systemd_encoding.strip()
+        assert r"""Environment="PAPERLESS_CONSUMER_IGNORE_PATTERN=[\".DS_STORE/*\",\"desktop.ini\"]" """.strip() == systemd_encoding, systemd_encoding
+
   '';
 })
