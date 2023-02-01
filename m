From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Revert "stdenv: disable libidn2+libunistring hack if external bootstrap"
Date: Wed, 01 Feb 2023 08:11:59 +0000
Message-ID: <213931.patch.b902cd274366@nixpkgs.nixlore.dev>
In-Reply-To: <213931@nixpkgs.nixlore.dev>
References: <213931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213931/commits/b902cd274366247d15d4e7c937416319433815d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 250c9e5a6feb18b58755b24d4f2684afde690e53.
---
 pkgs/stdenv/linux/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index e1de4d768b9d..c6eb7116dc57 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -403,7 +403,6 @@ in
         perl gnum4 bison;
       dejagnu = super.dejagnu.overrideAttrs (a: { doCheck = false; } );
 
-    } // lib.optionalAttrs (!enableGccExternalBootstrapForStdenv) {
       # We need libidn2 and its dependency libunistring as glibc dependency.
       # To avoid the cycle, we build against bootstrap libc, nuke references,
       # and use the result as input for our final glibc.  We also pass this pair
@@ -423,7 +422,6 @@ in
             "$out"/lib/lib*.so.*.*
         '';
       });
-    } // {
 
       # This also contains the full, dynamically linked, final Glibc.
       binutils = prevStage.binutils.override {
