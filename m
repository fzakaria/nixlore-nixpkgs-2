From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/78] flutter: Add mkFlutterApp as a passthru attribute
Date: Sun, 13 Nov 2022 13:25:53 +0000
Message-ID: <201027.patch.c59ce54f1d19@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/c59ce54f1d19be4f1f69652b46de72116b1928ed
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 8471f2f0da8b..007c10998b30 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -4,6 +4,7 @@
 , src
 
 , lib
+, callPackage
 , stdenv
 , autoPatchelfHook
 , git
@@ -108,6 +109,9 @@ let
         # When other derivations wrap this one, any unmodified files
         # found here should be included as-is, for tooling compatibility.
         sdk = self;
+        mkFlutterApp = callPackage ../../../build-support/flutter {
+          flutter = callPackage ./wrapper.nix { flutter = self; };
+        };
       };
 
       meta = with lib; {
