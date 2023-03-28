From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] stdenv, gcc: rename postPostInstall -> preFixup
Date: Tue, 28 Mar 2023 21:33:46 +0000
Message-ID: <223634.patch.132e7d110ff9@nixpkgs.nixlore.dev>
In-Reply-To: <223634@nixpkgs.nixlore.dev>
References: <223634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223634/commits/132e7d110ff979f72ac6f70f98f82300d2923c0b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit implements @SuperSandro2000's suggestion here:

  https://github.com/NixOS/nixpkgs/pull/209870#pullrequestreview-1358126339

I am submitting it as a separate PR in order to avoid a full rebuild
on Hydra.
---
 pkgs/development/compilers/gcc/common/libgcc.nix | 4 ++--
 pkgs/stdenv/linux/default.nix                    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
index 95d223e73f62..e35239360196 100644
--- a/pkgs/development/compilers/gcc/common/libgcc.nix
+++ b/pkgs/development/compilers/gcc/common/libgcc.nix
@@ -12,8 +12,8 @@ in
   outputs = previousAttrs.outputs ++ lib.optionals enableLibGccOutput [ "libgcc" ];
   # This is a separate phase because gcc assembles its phase scripts
   # in bash instead of nix (we should fix that).
-  preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "postPostInstallPhase" ];
-  postPostInstallPhase =
+  preFixupPhases = (previousAttrs.preFixupPhases or []) ++ [ "preFixupLibGccPhase" ];
+  preFixupLibGccPhase =
     # delete extra/unused builds of libgcc_s in non-langC builds
     # (i.e. libgccjit, gnat, etc) to avoid potential confusion
     lib.optionalString (!langC) ''
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 506ef9e4b2c9..181936de5ded 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -371,11 +371,11 @@ in
 
             # This is a separate phase because gcc assembles its phase scripts
             # in bash instead of nix (we should fix that).
-            preFixupPhases = (a.preFixupPhases or []) ++ [ "postPostInstallPhaseXgcc" ];
+            preFixupPhases = (a.preFixupPhases or []) ++ [ "preFixupXgccPhase" ];
 
             # This is needed to prevent "error: cycle detected in build of '...-xgcc-....drv'
             # in the references of output 'lib' from output 'out'"
-            postPostInstallPhaseXgcc = ''
+            preFixupXgccPhase = ''
               find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true
             '';
           });
