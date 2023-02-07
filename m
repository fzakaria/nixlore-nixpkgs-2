From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jpcre2: init at 10.32.01
Date: Tue, 07 Feb 2023 13:41:39 +0000
Message-ID: <215131.patch.44fb70457ac1@nixpkgs.nixlore.dev>
In-Reply-To: <215131@nixpkgs.nixlore.dev>
References: <215131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215131/commits/44fb70457ac14435683e153fecd624f9e79d5352
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jpcre2/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/jpcre2/default.nix

diff --git a/pkgs/development/libraries/jpcre2/default.nix b/pkgs/development/libraries/jpcre2/default.nix
new file mode 100644
index 000000000000..51fbba13ba0c
--- /dev/null
+++ b/pkgs/development/libraries/jpcre2/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pcre2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jpcre2";
+  version = "10.32.01";
+  rev = version;
+
+  src = fetchFromGitHub {
+    owner = "jpcre2";
+    repo = "jpcre2";
+    rev = "refs/tags/${version}";
+    hash = "sha256-CizjxAiajDLqajZKizMRAk5UEZA+jDeBSldPyIb6Ic8=";
+  };
+
+  buildInputs = [ pcre2 ];
+
+  meta = with lib; {
+    homepage = "https://docs.neuzunix.com/jpcre2/latest/";
+    description = "C++ wrapper for PCRE2 Library";
+    platforms = lib.platforms.all;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 344e1156ed1b..e957772e20cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20476,6 +20476,8 @@ with pkgs;
 
   jose = callPackage ../development/libraries/jose { };
 
+  jpcre2 = callPackage ../development/libraries/jpcre2 { };
+
   jshon = callPackage ../development/tools/parsing/jshon { };
 
   json2hcl = callPackage ../development/tools/json2hcl { };
