From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.me-cleaner: move to python-modules
Date: Thu, 16 Sep 2021 19:20:36 +0000
Message-ID: <138176.patch.27d94c8c9867@nixpkgs.nixlore.dev>
In-Reply-To: <138176@nixpkgs.nixlore.dev>
References: <138176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138176/commits/27d94c8c986742008fbc8421510709a113855836
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also drop old me_cleaner that pinned python2.
---
 .../python-modules/me-cleaner/default.nix     | 32 +++++++++++++++++++
 pkgs/tools/misc/me_cleaner/default.nix        | 24 --------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-packages.nix            |  2 ++
 5 files changed, 36 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/python-modules/me-cleaner/default.nix
 delete mode 100644 pkgs/tools/misc/me_cleaner/default.nix

diff --git a/pkgs/development/python-modules/me-cleaner/default.nix b/pkgs/development/python-modules/me-cleaner/default.nix
new file mode 100644
index 000000000000..de1cec8e316a
--- /dev/null
+++ b/pkgs/development/python-modules/me-cleaner/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, installShellFiles
+}:
+
+buildPythonPackage rec {
+  pname = "me-cleaner";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "corna";
+    repo = "me_cleaner";
+    rev = "v${version}";
+    sha256 = "sha256-RPamgHP2vQcsF4wWJcOBrzDdgUFbH7sDITmOUCkTsq0=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installManPage man/me_cleaner.1
+  '';
+
+  meta = with lib; {
+    description = "Tool for partial deblobbing of Intel ME/TXE firmware images";
+    homepage = "https://github.com/corna/me_cleaner/wiki";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ tnias ];
+  };
+}
diff --git a/pkgs/tools/misc/me_cleaner/default.nix b/pkgs/tools/misc/me_cleaner/default.nix
deleted file mode 100644
index f5e8f1524737..000000000000
--- a/pkgs/tools/misc/me_cleaner/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, python2, fetchFromGitHub }:
-
-python2.pkgs.buildPythonPackage rec {
-  pname = "me_cleaner";
-  version = "1.2";
-
-  src = fetchFromGitHub {
-    owner = "corna";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1bdj2clm13ir441vn7sv860xsc5gh71ja5lc2wn0gggnff0adxj4";
-  };
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Tool for partial deblobbing of Intel ME/TXE firmware images";
-    longDescription = ''
-      me_cleaner is a Python script able to modify an Intel ME firmware image
-      with the final purpose of reducing its ability to interact with the system.
-    '';
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dde0c63b9aad..5cee1f222137 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -528,6 +528,7 @@ mapAliases ({
   mathics = throw "mathics has been removed from nixpkgs, as it's unmaintained"; # added 2020-08-15
   matrique = spectral; # added 2020-01-27
   mbedtls_1_3 = throw "mbedtls_1_3 is end of life, see https://tls.mbed.org/kb/how-to/upgrade-2.0"; # added 2019-12-08
+  me_cleaner = me-cleaner; # added 2021-09-17
   meme = meme-image-generator; # added 2021-04-21
   mess = mame; # added 2019-10-30
   mcgrid = throw "mcgrid has been removed from nixpkgs, as it's not compatible with rivet 3"; # added 2020-05-23
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ec8e17f93c4..f78e26642433 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12866,7 +12866,7 @@ with pkgs;
     stdenv = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
   };
 
-  me_cleaner = callPackage ../tools/misc/me_cleaner { };
+  me-cleaner = with python3Packages; toPythonApplication me-cleaner;
 
   mesos-dns = callPackage ../servers/mesos-dns { };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 73d246b3b88e..747fc263d5de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4509,6 +4509,8 @@ in {
 
   MDP = callPackage ../development/python-modules/mdp { };
 
+  me-cleaner = callPackage ../development/python-modules/me-cleaner { };
+
   measurement = callPackage ../development/python-modules/measurement { };
 
   mecab-python3 = callPackage ../development/python-modules/mecab-python3 { };
