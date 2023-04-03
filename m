From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutagen: not broken on darwin
Date: Mon, 03 Apr 2023 12:59:04 +0000
Message-ID: <224475.patch.f797343034ee@nixpkgs.nixlore.dev>
In-Reply-To: <224475@nixpkgs.nixlore.dev>
References: <224475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224475/commits/f797343034ee289e7366e0358b6a27f1fcf7ad50
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built it on my macOS system and verified that the binary works.

❯ nix-shell -p nix-info --run "nix-info"
these 2 paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/4zlpnskr149hbnql0m7gscrgsgvkr1s9-nix-info
  /nix/store/54kggphb574mqgq5hmii0zk82613qj82-DarwinTools-1
copying path '/nix/store/54kggphb574mqgq5hmii0zk82613qj82-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/4zlpnskr149hbnql0m7gscrgsgvkr1s9-nix-info' from 'https://cache.nixos.org'...
system: "x86_64-darwin", multi-user?: no, version: nix-env (Nix) 2.13.3, channels(knl): "", nixpkgs: /nix/store/98xnrgz4wv1xlinjcs4s04cnx9qyv5db-nixpkgs-src

❯ result/bin/mutagen daemon start

❯ result/bin/mutagen sync list
--------------------------------------------------------------------------------
No synchronization sessions found
--------------------------------------------------------------------------------
---
 pkgs/tools/misc/mutagen/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
index 2758b348610c..a543278922ef 100644
--- a/pkgs/tools/misc/mutagen/default.nix
+++ b/pkgs/tools/misc/mutagen/default.nix
@@ -34,7 +34,6 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "Make remote development work with your local tools";
     homepage = "https://mutagen.io/";
     changelog = "https://github.com/mutagen-io/mutagen/releases/tag/v${version}";
