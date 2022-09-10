From: "Sarah Netzsch" <cid+git@cid-chan.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vapoursynth: Add a withPlugins to pythonPackages.vapoursynth
Date: Sat, 10 Sep 2022 11:09:11 +0000
Message-ID: <190660.patch.ddb2b156321f@nixpkgs.nixlore.dev>
In-Reply-To: <190660@nixpkgs.nixlore.dev>
References: <190660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190660/commits/ddb2b156321f004d88626551cc79fe866f687f58
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vapoursynth/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
index ec88f244aee6..3a72e5c2d9d0 100644
--- a/pkgs/development/python-modules/vapoursynth/default.nix
+++ b/pkgs/development/python-modules/vapoursynth/default.nix
@@ -1,4 +1,4 @@
-{ vapoursynth, cython, buildPythonPackage, unittestCheckHook }:
+{ vapoursynth, cython, buildPythonPackage, unittestCheckHook, python }:
 
 buildPythonPackage {
   pname = "vapoursynth";
@@ -19,6 +19,13 @@ buildPythonPackage {
 
   unittestFlagsArray = [ "-s" "$src/test" "-p" "'*test.py'" ];
 
+  passthru = {
+    withPlugins = plugins:
+      python.pkgs.vapoursynth.override {
+        vapoursynth = vapoursynth.withPlugins plugins;
+      };
+  };
+
   inherit (vapoursynth) meta;
 }
 
