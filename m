From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asterisk: add nixos test
Date: Mon, 02 May 2022 10:40:49 +0000
Message-ID: <171234.patch.b59f57139b18@nixpkgs.nixlore.dev>
In-Reply-To: <171234@nixpkgs.nixlore.dev>
References: <171234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171234/commits/b59f57139b185cea7d96b9f1e933437d9edca375
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/asterisk.nix          | 22 ++++++++++++++++++++++
 pkgs/servers/asterisk/default.nix |  7 +++++--
 3 files changed, 28 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/asterisk.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d3dc8b9ca08a..896a63ae5eec 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -78,6 +78,7 @@ in {
   amazon-init-shell = handleTest ./amazon-init-shell.nix {};
   apfs = handleTest ./apfs.nix {};
   apparmor = handleTest ./apparmor.nix {};
+  asterisk = handleTest ./asterisk.nix {};
   atd = handleTest ./atd.nix {};
   atop = handleTest ./atop.nix {};
   auth-mysql = handleTest ./auth-mysql.nix {};
diff --git a/nixos/tests/asterisk.nix b/nixos/tests/asterisk.nix
new file mode 100644
index 000000000000..812c31dbb1fb
--- /dev/null
+++ b/nixos/tests/asterisk.nix
@@ -0,0 +1,22 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "asterisk";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ yorickvp ];
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      services.asterisk = {
+        enable = true;
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("asterisk.service")
+
+    with machine.nested("Waiting for asterisk to work"):
+        machine.wait_until_succeeds("asterisk -r -x \"show uptime\"", timeout=10)
+  '';
+})
diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index 36927f4f6d3a..5bbf4d519f14 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, fetchsvn, fetchFromGitHub,
+{ stdenv, lib, fetchurl, fetchsvn, fetchFromGitHub, nixosTests,
   jansson, libedit, libxml2, libxslt, ncurses, openssl, sqlite,
   util-linux, dmidecode, libuuid, newt,
   lua, speex, libopus, opusfile, libogg,
@@ -162,7 +162,10 @@ in {
   asterisk-lts = versions.asterisk_18;
   asterisk-stable = versions.asterisk_19;
   asterisk = versions.asterisk_19.overrideAttrs (o: {
-    passthru = (o.passthru or {}) // { inherit updateScript; };
+    passthru = (o.passthru or {}) // {
+      inherit updateScript;
+      tests = { inherit (nixosTests) asterisk; };
+    };
   });
 
 } // versions
