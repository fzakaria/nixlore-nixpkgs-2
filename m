From: "Jari Vetoniemi" <jari.vetoniemi@cloudef.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidenv: support aarch64-darwin
Date: Thu, 17 Nov 2022 09:21:41 +0000
Message-ID: <201609.patch.cb3054980980@nixpkgs.nixlore.dev>
In-Reply-To: <201609@nixpkgs.nixlore.dev>
References: <201609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201609/commits/cb3054980980a06e6a181c5920c26585e5a6ecd2
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/androidenv/compose-android-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
index 4777e7f95a79..64b6b7fd2f15 100644
--- a/pkgs/development/mobile/androidenv/compose-android-packages.nix
+++ b/pkgs/development/mobile/androidenv/compose-android-packages.nix
@@ -29,6 +29,7 @@ let
   # Determine the Android os identifier from Nix's system identifier
   os = if stdenv.system == "x86_64-linux" then "linux"
     else if stdenv.system == "x86_64-darwin" then "macosx"
+    else if stdenv.system == "aarch64-darwin" then "macosx"
     else throw "No Android SDK tarballs are available for system architecture: ${stdenv.system}";
 
   # Uses mkrepo.rb to create a repo spec.
