From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/32] getpass-asterisk
Date: Sat, 14 Oct 2023 00:13:38 +0000
Message-ID: <260968.patch.8496b4211bd2@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/8496b4211bd2b798c194d8c913cfa6a57819e9e5
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../getpass-asterisk/default.nix              | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/getpass-asterisk/default.nix

diff --git a/pkgs/development/python-modules/getpass-asterisk/default.nix b/pkgs/development/python-modules/getpass-asterisk/default.nix
new file mode 100644
index 000000000000..c1c2e516a064
--- /dev/null
+++ b/pkgs/development/python-modules/getpass-asterisk/default.nix
@@ -0,0 +1,21 @@
+{ buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "getpass-asterisk";
+  version = "1.0.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "getpass_asterisk";
+    sha256 = "1sd99sss404hzp1zsks69q4ck186wgjv8g5p2m7glqng4jlmghvw";
+  };
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description =
+      "An alternative implementation for getpass that echoes masked password (such as asterisks)";
+    homepage = "https://github.com/secursive/getpass_asterisk";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e86e49697d14..3330140e3bc1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4449,6 +4449,8 @@ self: super: with self; {
 
   get-video-properties = callPackage ../development/python-modules/get-video-properties { };
 
+  getpass-asterisk = callPackage ../development/python-modules/getpass-asterisk { };
+
   gevent = callPackage ../development/python-modules/gevent { };
 
   geventhttpclient = callPackage ../development/python-modules/geventhttpclient { };
