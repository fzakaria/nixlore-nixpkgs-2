From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix __bootPackages when overriding
Date: Sun, 05 Sep 2021 19:57:55 +0000
Message-ID: <136804.patch.35de330f7db2@nixpkgs.nixlore.dev>
In-Reply-To: <136804@nixpkgs.nixlore.dev>
References: <136804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136804/commits/35de330f7db2e41174b34636581e1e4c547193cb
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we override stdenv instead of using // since
f110a182a66005782c0e58091bcda7243bf2a0ae, the __bootPackages and
__hatPackages attrs that were added using // are discarded. This
restores them so that they are still exposed in e.g. pkgsStatic.
---
 pkgs/stdenv/booter.nix          | 2 +-
 pkgs/stdenv/generic/default.nix | 6 ++++++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
index 51d617354e86..37430bc9bf4b 100644
--- a/pkgs/stdenv/booter.nix
+++ b/pkgs/stdenv/booter.nix
@@ -89,7 +89,7 @@ stageFuns: let
   folder = nextStage: stageFun: prevStage: let
     args = stageFun prevStage;
     args' = args // {
-      stdenv = args.stdenv // {
+      stdenv = args.stdenv.override {
         # For debugging
         __bootPackages = prevStage;
         __hatPackages = nextStage;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index d7fb1b0ba063..aa012bc7b066 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -52,6 +52,10 @@ let lib = import ../../../lib; in lib.makeOverridable (
 , # The implementation of `mkDerivation`, parameterized with the final stdenv so we can tie the knot.
   # This is convient to have as a parameter so the stdenv "adapters" work better
   mkDerivationFromStdenv ? import ./make-derivation.nix { inherit lib config; }
+
+  # previous / next stage for debugging, see stdenv/booter.nix
+, __bootPackages ? null
+, __hatPackages ? null
 }:
 
 let
@@ -166,6 +170,8 @@ let
       inherit overrides;
 
       inherit cc hasCC;
+
+      inherit __bootPackages __hatPackages;
     }
 
     # Propagate any extra attributes.  For instance, we use this to
