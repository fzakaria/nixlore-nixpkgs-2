From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sssnake: apply suggestions
Date: Tue, 05 Sep 2023 15:01:18 +0000
Message-ID: <253441.patch.ccc5e0cc3ded@nixpkgs.nixlore.dev>
In-Reply-To: <253441@nixpkgs.nixlore.dev>
References: <253441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253441/commits/ccc5e0cc3ded01382894d784c840f21465525a71
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sssnake/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ss/sssnake/package.nix b/pkgs/by-name/ss/sssnake/package.nix
index cf996d01ac620..d50d624781b08 100644
--- a/pkgs/by-name/ss/sssnake/package.nix
+++ b/pkgs/by-name/ss/sssnake/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   ncurses,
-  ...
 }:
 stdenv.mkDerivation rec {
   pname = "sssnake";
@@ -14,14 +13,12 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     hash = "sha256-zkErOV6Az0kJdwyXzMCnVW1997zpAB79TBvf/41Igic=";
   };
-  nativeBuildInputs = [ncurses];
+  buildInputs = [ncurses];
   makeFlags = [
     "PREFIX=$(out)"
   ];
   meta = with lib; {
-    description = mdDoc ''
-      Cli snake game that plays itself
-    '';
+    description = "Cli snake game that plays itself";
     homepage = "https://github.com/angeljumbo/sssnake";
     license = with licenses; [mit];
     platforms = platforms.unix;
