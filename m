From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: no rebuild cross fix
Date: Sun, 23 Jul 2023 01:56:30 +0000
Message-ID: <244950.patch.6038dbe8dfb8@nixpkgs.nixlore.dev>
In-Reply-To: <244950@nixpkgs.nixlore.dev>
References: <244950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244950/commits/6038dbe8dfb888dc9f8ad0178cb1ffce7cd363c6
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librsvg/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 9974826573a7..57d33cd47e91 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Merge gdkpixbuf and librsvg loaders
     cat ${lib.getLib gdk-pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
     mv $GDK_PIXBUF/loaders.cache.tmp $GDK_PIXBUF/loaders.cache
+    '' + lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) ''
 
     mkdir -p "$out/share/bash-completion/completions/"
     $out/bin/rsvg-convert --completion bash > "$out/share/bash-completion/completions/rsvg-convert"
