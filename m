From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix usage of native check inputs when using strictDeps, fixes #161570
Date: Sat, 06 Aug 2022 10:51:37 +0000
Message-ID: <185406.patch.90fe327540ab@nixpkgs.nixlore.dev>
In-Reply-To: <185406@nixpkgs.nixlore.dev>
References: <185406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185406/commits/90fe327540abc9923e7df7b419d0041041b58384
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past `checkInputs` were added to `nativeBuildInputs`. This was
primarily done for convenience, since the introduction of `checkInputs`
broke testing of Python packages (which already had the concept of
`checkInputs`), and fixing all expressions directly was a hassle.

Now we do the right thing, making sure `checkInputs` is added to
`buildInputs` and also introducing `nativeCheckInputs` which is meant
for things like hooks.

Note this will require fixing all Python expressions using
`checkInputs`.

See #161570 for more details on this topic.
---
 pkgs/stdenv/generic/make-derivation.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 73030e7d941e..79110c456461 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -102,7 +102,9 @@ let
 , depsTargetTargetPropagated  ? [] #  1 ->  1
 
 , checkInputs                 ? []
+, checkNativeInputs           ? []
 , installCheckInputs          ? []
+, nativeInstallCheckInputs    ? []
 
 # Configure Phase
 , configureFlags ? []
@@ -212,13 +214,15 @@ else let
       (map (drv: drv.nativeDrv or drv) (checkDependencyList "nativeBuildInputs" nativeBuildInputs
          ++ lib.optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
          ++ lib.optional stdenv.hostPlatform.isWindows ../../build-support/setup-hooks/win-dll-link.sh
-         ++ lib.optionals doCheck checkInputs
-         ++ lib.optionals doInstallCheck' installCheckInputs))
+         ++ lib.optionals doCheck checkNativeInputs
+         ++ lib.optionals doInstallCheck' nativeInstallCheckInputs))
       (map (drv: drv.__spliced.buildTarget or drv) (checkDependencyList "depsBuildTarget" depsBuildTarget))
     ]
     [
       (map (drv: drv.__spliced.hostHost or drv) (checkDependencyList "depsHostHost" depsHostHost))
-      (map (drv: drv.crossDrv or drv) (checkDependencyList "buildInputs" buildInputs))
+      (map (drv: drv.crossDrv or drv) (checkDependencyList "buildInputs" buildInputs
+        ++ lib.optionals doCheck checkInputs
+        ++ lib.optionals doInstallCheck' installCheckInputs))
     ]
     [
       (map (drv: drv.__spliced.targetTarget or drv) (checkDependencyList "depsTargetTarget" depsTargetTarget))
