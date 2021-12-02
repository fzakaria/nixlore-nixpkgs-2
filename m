From: "Tom Prince" <tom.prince@private.storage>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move where a couple of existing packages are disabled on python2.
Date: Thu, 02 Dec 2021 20:59:37 +0000
Message-ID: <148329.patch.be0ecaaf010d@nixpkgs.nixlore.dev>
In-Reply-To: <148329@nixpkgs.nixlore.dev>
References: <148329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148329/commits/be0ecaaf010d615f44e1315ed7a56b1283aa231e
X-GitHub-Login: tomprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This moves where the package are disabled to `pkgs/top-level/python2-packages.nix`.

(cherry picked from commit 427912ea93fc9f4025b2565171389b89588a0c1e)
---
 pkgs/top-level/python-packages.nix  | 8 ++++----
 pkgs/top-level/python2-packages.nix | 4 ++++
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 557cb74c7ce2..18f28b5c115c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5400,10 +5400,10 @@ in {
 
   opentracing = callPackage ../development/python-modules/opentracing { };
 
-  openvino = disabledIf isPy27 (toPythonModule (pkgs.openvino.override {
+  openvino = toPythonModule (pkgs.openvino.override {
     inherit (self) python;
     enablePython = true;
-  }));
+  });
 
   openwebifpy = callPackage ../development/python-modules/openwebifpy { };
 
@@ -8131,9 +8131,9 @@ in {
 
   recaptcha_client = callPackage ../development/python-modules/recaptcha_client { };
 
-  recoll = disabledIf (!isPy3k) (toPythonModule (pkgs.recoll.override {
+  recoll = toPythonModule (pkgs.recoll.override {
     python3Packages = self;
-  }));
+  });
 
   recommonmark = callPackage ../development/python-modules/recommonmark { };
 
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 43342d861027..0fba86ab9cd1 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -380,6 +380,8 @@ with self; with super; {
 
   openpyxl = callPackage ../development/python-modules/openpyxl/2.nix { };
 
+  openvino = disabled super.openvino;
+
   openwrt-luci-rpc = disabled super.openwrt-luci-rpc;
 
   opt-einsum = callPackage ../development/python-modules/opt-einsum/2.nix { };
@@ -529,6 +531,8 @@ with self; with super; {
 
   remotecv = callPackage ../development/python-modules/remotecv { };
 
+  recoll = disabled super.recoll;
+
   rhpl = callPackage ../development/python-modules/rhpl { };
 
   rivet = disabled super.rivet;
