From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.ipython: fix deps
Date: Sun, 23 Jan 2022 03:16:05 +0000
Message-ID: <156254.patch.7adbab7fb288@nixpkgs.nixlore.dev>
In-Reply-To: <156254@nixpkgs.nixlore.dev>
References: <156254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156254/commits/7adbab7fb28810f94010c9104d00da3ef468881c
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipython/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index 3ead79dbaf14..d1f6f4f3c301 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -9,6 +9,7 @@
 , nose
 , pygments
 # Runtime dependencies
+, black
 , jedi
 , decorator
 , matplotlib-inline
@@ -18,6 +19,7 @@
 , pexpect
 , appnope
 , backcall
+, stack-data
 }:
 
 buildPythonPackage rec {
@@ -39,10 +41,12 @@ buildPythonPackage rec {
   checkInputs = [ nose pygments ];
 
   propagatedBuildInputs = [
+    black
     jedi
     decorator
     matplotlib-inline
     pickleshare
+    stack-data
     traitlets
     prompt-toolkit
     pygments
