From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffpass: init at 0.5.0
Date: Mon, 21 Feb 2022 08:59:50 +0000
Message-ID: <161195.patch.4bd49fe8f0b4@nixpkgs.nixlore.dev>
In-Reply-To: <161195@nixpkgs.nixlore.dev>
References: <161195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161195/commits/4bd49fe8f0b4198da6a850763d423f891f7b228b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffpass allows to extract passwords from firefox (like
firefox_decrypt.py) and also to re-import them to firefox (unlike
firefox_decrypt.py).  Having both import and export makes it easy to
version control your passwords and sync them across multiple machines
using simple unixy tools like shell scripts and git.
---
 pkgs/tools/security/ffpass/default.nix | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/security/ffpass/default.nix

diff --git a/pkgs/tools/security/ffpass/default.nix b/pkgs/tools/security/ffpass/default.nix
new file mode 100644
index 000000000000..bce40f1a593a
--- /dev/null
+++ b/pkgs/tools/security/ffpass/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, python37Packages
+}:
+
+python37Packages.callPackage ({ buildPythonPackage }:
+  buildPythonPackage rec {
+    pname = "ffpass";
+    version = "0.5.0";
+    src = fetchFromGitHub {
+      owner = "louisabraham";
+      repo = "ffpass";
+      rev = "12d6fbaefa48508aadf4dc6d9cb4ea799b9f9dcd";
+      sha256 = "sha256-sCg43Eu1PzykbOkMtjfVRNiMbVFThHj4urAQG03JrQk=";
+    };
+    propagatedBuildInputs = [ python37Packages.pycryptodome python37Packages.pyasn1 ];
+
+    meta = with lib; {
+      homepage = "https://github.com/louisabraham/ffpass";
+      description = "A tool to import and export Mozilla Firefox passwords";
+      license = licenses.mit;
+      maintainers = with maintainers; [ ];
+    };
+  }) {}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9be6bb9b429..bf1db9836608 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25705,6 +25705,8 @@ with pkgs;
 
   fdupes = callPackage ../tools/misc/fdupes { };
 
+  ffpass = callPackage ../tools/security/ffpass { };
+
   feh = callPackage ../applications/graphics/feh { };
 
   filezilla = callPackage ../applications/networking/ftp/filezilla { };
