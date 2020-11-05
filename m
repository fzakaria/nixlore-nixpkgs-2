From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] wrapPython: call it from python/hooks
Date: Thu, 05 Nov 2020 17:48:27 +0000
Message-ID: <102949.patch.1fd7fc0ca67e@nixpkgs.nixlore.dev>
In-Reply-To: <102949@nixpkgs.nixlore.dev>
References: <102949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102949/commits/1fd7fc0ca67ef949aed25a1fa54d8df018c09d43
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is where all Python-related hooks can be found.
---
 pkgs/development/interpreters/python/hooks/default.nix | 5 +++++
 pkgs/top-level/python-packages.nix                     | 8 +++-----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d14eb9cbb09d..788b2fd098bc 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -3,6 +3,7 @@
 , lib
 , callPackage
 , makeSetupHook
+, makeWrapper
 , disabledIf
 , isPy3k
 , ensureNewerSourcesForZipFilesHook
@@ -153,4 +154,8 @@ in rec {
       name = "wheel-unpack-hook.sh";
       deps = [ wheel ];
     } ./wheel-unpack-hook.sh) {};
+
+  wrapPython = callPackage ../wrap-python.nix {
+    inherit python makeSetupHook makeWrapper;
+  };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d209c34bdd8f..5af5fc0fabc0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -124,11 +124,9 @@ in {
     setuptoolsBuildHook
     setuptoolsCheckHook
     venvShellHook
-    wheelUnpackHook;
-
-  # helpers
-
-  wrapPython = callPackage ../development/interpreters/python/wrap-python.nix {inherit python; inherit (pkgs) makeSetupHook makeWrapper; };
+    wheelUnpackHook
+    wrapPython
+    ;
 
   # Dont take pythonPackages from "global" pkgs scope to avoid mixing python versions
   pythonPackages = self;
