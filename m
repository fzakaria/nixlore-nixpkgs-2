From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] make-derivation: update dependency set names in computed{ImpureHostDeps,SandboxProfile}
Date: Fri, 21 Apr 2023 20:19:52 +0000
Message-ID: <227502.patch.f6bb114cc18d@nixpkgs.nixlore.dev>
In-Reply-To: <227502@nixpkgs.nixlore.dev>
References: <227502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227502/commits/f6bb114cc18db2ee443d1785ac34579b62ab1f5f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index d613d43c1963..bc2916bd8277 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -274,8 +274,8 @@ else let
 
   computedSandboxProfile =
     lib.concatMap (input: input.__propagatedSandboxProfile or [])
-      (stdenv.extraNativeBuildInputs
-       ++ stdenv.extraBuildInputs
+      (stdenv.extraDepsBuildHost
+       ++ stdenv.extraDepsHostTarget
        ++ lib.concatLists dependencies);
 
   computedPropagatedSandboxProfile =
@@ -284,8 +284,8 @@ else let
 
   computedImpureHostDeps =
     lib.unique (lib.concatMap (input: input.__propagatedImpureHostDeps or [])
-      (stdenv.extraNativeBuildInputs
-       ++ stdenv.extraBuildInputs
+      (stdenv.extraDepsBuildHost
+       ++ stdenv.extraDepsHostTarget
        ++ lib.concatLists dependencies));
 
   computedPropagatedImpureHostDeps =
