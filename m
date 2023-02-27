From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lzwolf: pin SDL2_mixer to 2.0.x
Date: Mon, 27 Feb 2023 17:02:37 +0000
Message-ID: <218646.patch.87cb67b8c6ef@nixpkgs.nixlore.dev>
In-Reply-To: <218646@nixpkgs.nixlore.dev>
References: <218646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218646/commits/87cb67b8c6ef4c708667909d7c65c04e09403f16
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lzwolf/default.nix   | 2 ++
 pkgs/top-level/all-packages.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/games/lzwolf/default.nix b/pkgs/games/lzwolf/default.nix
index 4faa7419b7ab..30d34ffa2ce1 100644
--- a/pkgs/games/lzwolf/default.nix
+++ b/pkgs/games/lzwolf/default.nix
@@ -5,6 +5,7 @@
 
 stdenv.mkDerivation rec {
   pname = "lzwolf";
+  # Fix-Me: Remember to remove SDL2_mixer pin (at top-level) on next lzwolf upgrade.
   version = "unstable-2022-01-04";
 
   src = fetchFromBitbucket {
@@ -13,6 +14,7 @@ stdenv.mkDerivation rec {
     rev = "6e470316382b87378966f441e233760ce0ff478c";
     sha256 = "sha256-IbZleY2FPyW3ORIGO2YFXQyAf1l9nDthpJjEKTTsilM=";
   };
+
   nativeBuildInputs = [ p7zip cmake ];
   buildInputs = [
     SDL2 bzip2 zlib libjpeg SDL2_mixer SDL2_net libsndfile mpg123
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adca185b1c88..fb12c22a4cf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9663,7 +9663,7 @@ with pkgs;
 
   lzop = callPackage ../tools/compression/lzop { };
 
-  lzwolf = callPackage ../games/lzwolf { };
+  lzwolf = callPackage ../games/lzwolf { SDL2_mixer = SDL2_mixer_2_0; };
 
   macchanger = callPackage ../os-specific/linux/macchanger { };
 
