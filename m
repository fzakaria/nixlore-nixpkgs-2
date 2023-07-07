From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages: avoid repeated let-ins
Date: Fri, 07 Jul 2023 12:01:58 +0000
Message-ID: <242050.patch.617f84e464e0@nixpkgs.nixlore.dev>
In-Reply-To: <242050@nixpkgs.nixlore.dev>
References: <242050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242050/commits/617f84e464e0e163f846ea590eac4b12bbbd0689
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../redist/build-cuda-redist-package.nix          | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
index 9e43970ca85e..8d741394c15b 100644
--- a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
+++ b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
@@ -5,7 +5,7 @@
 , autoPatchelfHook
 , autoAddOpenGLRunpathHook
 , manifestAttribute ? null
-}:
+}@inputs:
 
 pname:
 attrs:
@@ -27,15 +27,10 @@ let
 
   inherit (stdenv) system;
 
-  renames = {
-    manifestAttribute =
-      if manifestAttribute == null
-      then systemToManifestAttributeOrDefault "linux-x86_64" system
-      else manifestAttribute;
-  };
-in
-let
-  inherit (renames) manifestAttribute;
+  manifestAttribute =
+    if !inputs?manifestAttribute || inputs.manifestAttribute == null
+    then systemToManifestAttributeOrDefault "linux-x86_64" system
+    else inputs.manifestAttribute;
 
   # Generally, we avoid assertions in favour of setting the `meta.broken`
   # attribute, which can be overridden by the user. These tests are assertions
