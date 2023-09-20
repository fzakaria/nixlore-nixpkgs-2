From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] nix-required-mounts: refactor: drop unused arguments
Date: Wed, 20 Sep 2023 04:16:47 +0000
Message-ID: <256230.patch.7d667a0996d7@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230/commits/7d667a0996d718b2384ac280ff2b4c9ad22e2beb
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-required-mounts/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-required-mounts/package.nix b/pkgs/by-name/ni/nix-required-mounts/package.nix
index a7b9c3093e3f..197e0812a8ec 100644
--- a/pkgs/by-name/ni/nix-required-mounts/package.nix
+++ b/pkgs/by-name/ni/nix-required-mounts/package.nix
@@ -1,6 +1,5 @@
 {
   addOpenGLRunpath,
-  cmake,
   allowedPatternsPath ? callPackage ./closure.nix { inherit allowedPatterns; },
   allowedPatterns ? rec {
     # This config is just an example.
@@ -19,16 +18,13 @@
     ];
     nvidia-gpu.unsafeFollowSymlinks = true;
   },
-  buildPackages,
   callPackage,
   extraWrapperArgs ? [ ],
-  formats,
   lib,
   makeWrapper,
   nix,
   nixosTests,
   python3Packages,
-  runCommand,
 }:
 
 let
