From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gnat*: take bootstrap gnat compiler from buildPackages
Date: Thu, 22 Jul 2021 21:02:02 +0000
Message-ID: <131136.patch.0ebfc3a3b82b@nixpkgs.nixlore.dev>
In-Reply-To: <131136@nixpkgs.nixlore.dev>
References: <131136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131136/commits/0ebfc3a3b82b30748d3f03c11d1dae3bfdcd8477
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to overriding and use in string interpolation, our splicing magic
doesn't work and we need to do this explicitly.
---
 pkgs/top-level/all-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f519f10fdf9b..397f2c265233 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11149,7 +11149,7 @@ in
     langCC = false;
     langAda = true;
     profiledCompiler = false;
-    inherit gnatboot;
+    inherit (buildPackages) gnatboot;
   });
 
   gnat9 = wrapCC (gcc9.cc.override {
@@ -11158,7 +11158,7 @@ in
     langCC = false;
     langAda = true;
     profiledCompiler = false;
-    gnatboot = gnat6;
+    gnatboot = buildPackages.gnat6;
   });
 
   gnat10 = wrapCC (gcc10.cc.override {
@@ -11167,7 +11167,7 @@ in
     langCC = false;
     langAda = true;
     profiledCompiler = false;
-    gnatboot = gnat6;
+    gnatboot = buildPackages.gnat6;
   });
 
   gnat11 = wrapCC (gcc11.cc.override {
@@ -11176,7 +11176,7 @@ in
     langCC = false;
     langAda = true;
     profiledCompiler = false;
-    gnatboot = gnat6;
+    gnatboot = buildPackages.gnat6;
   });
 
   gnatboot = wrapCC (callPackage ../development/compilers/gnatboot { });
