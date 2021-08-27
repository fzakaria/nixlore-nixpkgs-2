From: "Junji Hashimoto" <junji.hashimoto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Revert the argument of version, and remove 0.9.1
Date: Fri, 27 Aug 2021 08:04:23 +0000
Message-ID: <135874.patch.cb5023dbf14e@nixpkgs.nixlore.dev>
In-Reply-To: <135874@nixpkgs.nixlore.dev>
References: <135874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135874/commits/cb5023dbf14e997935c83434b976f553aef642f0
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchvision/bin.nix          |  2 +-
 .../torchvision/binary-hashes.nix               | 17 -----------------
 2 files changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
index cac01cbcb596..e874d22c1029 100644
--- a/pkgs/development/python-modules/torchvision/bin.nix
+++ b/pkgs/development/python-modules/torchvision/bin.nix
@@ -9,13 +9,13 @@
 , pillow
 , python
 , pytorch-bin
-, version ? "0.10.0"
 }:
 
 let
   pyVerNoDot = builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion;
   srcs = import ./binary-hashes.nix version;
   unsupported = throw "Unsupported system";
+  version = "0.10.0";
 in buildPythonPackage {
   inherit version;
 
diff --git a/pkgs/development/python-modules/torchvision/binary-hashes.nix b/pkgs/development/python-modules/torchvision/binary-hashes.nix
index 3b8fd7aaefa5..c9b5a4df42ea 100644
--- a/pkgs/development/python-modules/torchvision/binary-hashes.nix
+++ b/pkgs/development/python-modules/torchvision/binary-hashes.nix
@@ -6,23 +6,6 @@
 # To add a new version, run "prefetch.sh 'new-version'" to paste the generated file as follows.
 
 version : builtins.getAttr version {
-  "0.9.1" = {
-    x86_64-linux-37 = {
-      name = "torchvision-0.9.1-cp37-cp37m-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu111/torchvision-0.9.1%2Bcu111-cp37-cp37m-linux_x86_64.whl";
-      hash = "sha256-7EMVB8KZg2I3P4RqnIVk/7OOAPA1OWOipns58cSCUrw=";
-    };
-    x86_64-linux-38 = {
-      name = "torchvision-0.9.1-cp38-cp38-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu111/torchvision-0.9.1%2Bcu111-cp38-cp38-linux_x86_64.whl";
-      hash = "sha256-VjsCBW9Lusr4aDQLqaFh5dpV/5ZJ5PDs7nY4CbCHDTA=";
-    };
-    x86_64-linux-39 = {
-      name = "torchvision-0.9.1-cp39-cp39-linux_x86_64.whl";
-      url = "https://download.pytorch.org/whl/cu111/torchvision-0.9.1%2Bcu111-cp39-cp39-linux_x86_64.whl";
-      hash = "sha256-pzR7TBE+WcAmozskoeOVBuMkGJf9tvsaXsUkTcu86N8=";
-    };
-  };
   "0.10.0" = {
     x86_64-linux-37 = {
       name = "torchvision-0.10.0-cp37-cp37m-linux_x86_64.whl";
