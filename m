From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "pythonPackages.thorlabspm100: init at 1.2.2"
Date: Thu, 29 Jun 2023 08:17:37 +0000
Message-ID: <240497.patch.e8b537e3720a@nixpkgs.nixlore.dev>
In-Reply-To: <240497@nixpkgs.nixlore.dev>
References: <240497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240497/commits/e8b537e3720ac8e26d2da41fa6484f4cd40c1562
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ea42d7ed2fb3649bee37d748821ff96242352f6b.
---
 maintainers/maintainer-list.nix               |  6 ----
 .../python-modules/thorlabspm100/default.nix  | 29 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 37 deletions(-)
 delete mode 100644 pkgs/development/python-modules/thorlabspm100/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0dc182dbce99..97e7c4ffed62 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5617,12 +5617,6 @@
     githubId = 134872;
     name = "Sergei Lukianov";
   };
-  fsagbuya = {
-    email = "fa@m-labs.ph";
-    github = "fsagbuya";
-    githubId = 77672306;
-    name = "Florian Agbuya";
-  };
   fstamour = {
     email = "fr.st-amour@gmail.com";
     github = "fstamour";
diff --git a/pkgs/development/python-modules/thorlabspm100/default.nix b/pkgs/development/python-modules/thorlabspm100/default.nix
deleted file mode 100644
index 7159389c3399..000000000000
--- a/pkgs/development/python-modules/thorlabspm100/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pytestCheckHook
-, pytest-runner
-, setuptools-scm
-}:
-
-buildPythonPackage rec {
-  version = "1.2.2";
-  pname = "ThorlabsPM100";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "881cec8149b17c77d4af0097ee3fdb40eaeb618c876d49f1bc42c87611737967";
-  };
-
-  propagatedBuildInputs = [
-    setuptools-scm
-    pytest-runner
-  ];
-
-  meta = with lib; {
-    description = "Interface to the PM100A/D power meter from Thorlabs";
-    homepage = "https://github.com/clade/ThorlabsPM100/";
-    license = licenses.bsd1;
-    maintainers = with maintainers; [ fsagbuya ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40fea6b76c12..71b66cd0b074 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12244,8 +12244,6 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate CoreFoundation CoreGraphics CoreVideo;
   };
 
-  thorlabspm100 = callPackage ../development/python-modules/thorlabspm100 { };
-
   threadloop = callPackage ../development/python-modules/threadloop { };
 
   threadpool = callPackage ../development/python-modules/threadpool { };
