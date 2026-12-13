From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] frodo4: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:36:37 +0000
Message-ID: <602056.patch.00fb2044b6cc@nixpkgs.nixlore.dev>
In-Reply-To: <602056@nixpkgs.nixlore.dev>
References: <602056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602056/commits/00fb2044b6ccd6ffcc024ac047d09ef0a56dc3ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frodo4/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fr/frodo4/package.nix b/pkgs/by-name/fr/frodo4/package.nix
index 9f49ba742498..052668cccaea 100644
--- a/pkgs/by-name/fr/frodo4/package.nix
+++ b/pkgs/by-name/fr/frodo4/package.nix
@@ -20,10 +20,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-C9WniyzSGpfs5fZOqqDlFz0je0K5VEpcND5QCaXm9K0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     automake
     pkg-config
+    SDL2 # AM_PATH_SDL2 macro
     wrapGAppsHook3
   ];
 
