From: "kamil-beker" <kamil@fourtheon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin - update default.nix platforms
Date: Sat, 08 Apr 2023 18:38:23 +0000
Message-ID: <225324.patch.48ba4763935a@nixpkgs.nixlore.dev>
In-Reply-To: <225324@nixpkgs.nixlore.dev>
References: <225324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225324/commits/48ba4763935abcf887ce4925f52b2186b4f55c5d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/odin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
index 5845be142b62..ceaf766bd3c8 100644
--- a/pkgs/development/compilers/odin/default.nix
+++ b/pkgs/development/compilers/odin/default.nix
@@ -7,7 +7,8 @@
 
 let
   inherit (llvmPackages) stdenv;
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "odin";
   version = "0.13.0";
 
@@ -52,6 +53,6 @@ in stdenv.mkDerivation rec {
     homepage = "https://odin-lang.org/";
     license = licenses.bsd2;
     maintainers = with maintainers; [ luc65r ];
-    platforms = platforms.x86_64;
+    platforms = platforms.darwin ++ platforms.linux;
   };
 }
