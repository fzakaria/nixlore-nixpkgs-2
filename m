From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retain libSDL2main.a
Date: Wed, 08 Dec 2021 11:15:08 +0000
Message-ID: <149601.patch.125c85f5392d@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601/commits/125c85f5392d182219944e017a7f82120ebcf39b
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/SDL2/default.nix b/pkgs/development/libraries/SDL2/default.nix
index d02dac1f562f..c989cd7cb074 100644
--- a/pkgs/development/libraries/SDL2/default.nix
+++ b/pkgs/development/libraries/SDL2/default.nix
@@ -98,6 +98,8 @@ stdenv.mkDerivation rec {
       rm $out/lib/*.a
     fi
     moveToOutput bin/sdl2-config "$dev"
+    # libSDL2main.a is required by other packages
+    cp $dev/lib/libSDL2main.a $out/lib/
   '';
 
   # SDL is weird in that instead of just dynamically linking with
