From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mp3blaster: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:39:39 +0000
Message-ID: <602058.patch.5175df9f5e7b@nixpkgs.nixlore.dev>
In-Reply-To: <602058@nixpkgs.nixlore.dev>
References: <602058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602058/commits/5175df9f5e7b64214b7c5b1a1b13e76e42c03a16
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp3blaster/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mp/mp3blaster/package.nix b/pkgs/by-name/mp/mp3blaster/package.nix
index 6c86e6faf4cf..39270937e9b1 100644
--- a/pkgs/by-name/mp/mp3blaster/package.nix
+++ b/pkgs/by-name/mp/mp3blaster/package.nix
@@ -29,12 +29,19 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     ncurses
     libvorbis
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin SDL;
 
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "ac_cv_path_SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}"
+  ];
+
   env.NIX_CFLAGS_COMPILE = toString (
     [
       "-Wno-narrowing"
