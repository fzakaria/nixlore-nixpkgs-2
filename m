From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mona-sans: use finalAttrs pattern
Date: Sat, 02 Sep 2023 15:03:07 +0000
Message-ID: <252958.patch.0c0688da298b@nixpkgs.nixlore.dev>
In-Reply-To: <252958@nixpkgs.nixlore.dev>
References: <252958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252958/commits/0c0688da298bbcdc2946df37b9c3a55f4d98a23c
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/mona-sans/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/mona-sans/default.nix b/pkgs/data/fonts/mona-sans/default.nix
index d68e0b65c2224..a35ba7186889b 100644
--- a/pkgs/data/fonts/mona-sans/default.nix
+++ b/pkgs/data/fonts/mona-sans/default.nix
@@ -3,12 +3,12 @@
 , fetchFromGitHub
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mona-sans";
   version = "1.0.1";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     owner = "github";
     repo = "mona-sans";
     sha256 = "sha256-XvqLFzlgIqx9aZH2SEAtwMiuWgUiDi/gHGSpfreUHuk=";
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "A variable font from GitHub";
     homepage = "https://github.com/github/mona-sans";
-    changelog = "https://github.com/github/mona-sans/releases/tag/v${version}";
+    changelog = "https://github.com/github/mona-sans/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.ofl;
     longDescription = ''
       A strong and versatile typeface, designed together with Degarism and
@@ -38,4 +38,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.platforms.all;
   };
-}
+})
