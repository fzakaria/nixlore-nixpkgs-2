From: "Matthew Penner" <me@matthewp.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mutagen-compose: unmark as broken on darwin
Date: Sat, 04 Mar 2023 19:42:06 +0000
Message-ID: <219554.patch.768de7fd4d6b@nixpkgs.nixlore.dev>
In-Reply-To: <219554@nixpkgs.nixlore.dev>
References: <219554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219554/commits/768de7fd4d6b3c19e9b982b74fb51a2460c91cb3
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mutagen-compose/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/mutagen-compose/default.nix b/pkgs/tools/misc/mutagen-compose/default.nix
index d3c460781058..090feb225bf0 100644
--- a/pkgs/tools/misc/mutagen-compose/default.nix
+++ b/pkgs/tools/misc/mutagen-compose/default.nix
@@ -28,7 +28,6 @@ buildGoModule rec {
   tags = [ "mutagencompose" ] ++ lib.optional withSSPL "mutagensspl";
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Compose with Mutagen integration";
     homepage = "https://mutagen.io/";
     changelog = "https://github.com/mutagen-io/mutagen-compose/releases/tag/v${version}";
