From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: 1.23.2 -> 1.24.0
Date: Fri, 04 Dec 2026 04:17:29 +0000
Message-ID: <594305.r6183142110@nixpkgs.nixlore.dev>
In-Reply-To: <594305@nixpkgs.nixlore.dev>
References: <594305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594305#pullrequestreview-6183142110
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204041729.24b7rg1KeFlkGlEebG2G3zm6yxkXcPdRvxAEOovfNuc@z>

hashes checked out locally and good, 1.24.0 upstream added ssh2 for the dedicated server feature. `cargoSetupHook` sets `LIBSSH2_SYS_USE_PKG_CONFIG=1` but it isn't in `buildInputs`, so it falls back. `ldd` showed no libssh2 and the binary carries `SSH-2.0-libssh2_1.11.1_DEV`

adding `libssh2` and `zlib` to `buildInputs` fixes it, tested and passed locally. 

```
diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index 186691112770..74e53b13a978 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -17,9 +17,11 @@
   aws-lc,
   glib-networking,
   libsoup_3,
+  libssh2,
   openssl,
   sqlite,
   webkitgtk_4_1,
+  zlib,

   nix-update-script,
 }:
@@ -93,9 +95,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     glib-networking # needed to load icons
     libsoup_3
+    libssh2
     openssl
     sqlite
     webkitgtk_4_1
+    zlib
   ];

   passthru.updateScript = nix-update-script { };
```
