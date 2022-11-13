From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/78] flutter: Rename "self" to "unwrapped" in main derivation
Date: Sun, 13 Nov 2022 13:25:55 +0000
Message-ID: <201027.patch.cedcb0b77293@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/cedcb0b7729390eb6dc3c32734a58485d2b090ea
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 007c10998b30..e332af2e3560 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -24,7 +24,7 @@ let
     libepoxy
   ];
 
-  self =
+  unwrapped =
     stdenv.mkDerivation {
       name = "flutter-${version}-unwrapped";
       inherit src patches version;
@@ -108,9 +108,9 @@ let
         # The derivation containing the original Flutter SDK files.
         # When other derivations wrap this one, any unmodified files
         # found here should be included as-is, for tooling compatibility.
-        sdk = self;
+        sdk = unwrapped;
         mkFlutterApp = callPackage ../../../build-support/flutter {
-          flutter = callPackage ./wrapper.nix { flutter = self; };
+          flutter = callPackage ./wrapper.nix { flutter = unwrapped; };
         };
       };
 
@@ -128,4 +128,4 @@ let
     }
   ;
 in
-self
+unwrapped
