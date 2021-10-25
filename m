From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] bintools: add fixme failglob comment
Date: Mon, 25 Oct 2021 13:45:16 +0000
Message-ID: <142860.patch.ed83ff9bc982@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/ed83ff9bc9828c1a2881486ac3dd81c44206c4e2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/bintools-wrapper/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 95010f4ff3c5..26fb7f16c7f6 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -245,7 +245,12 @@ stdenv.mkDerivation {
     + optionalString (sharedLibraryLoader != null) ''
       if [[ -z ''${dynamicLinker+x} ]]; then
         echo "Don't know the name of the dynamic linker for platform '${targetPlatform.config}', so guessing instead." >&2
+        # FIXME the glob fails sometimes, it should succeed without the shopt lines
+        shopt -u failglob
+        shopt -s nullglob
         local dynamicLinker="${sharedLibraryLoader}/lib/ld*.so.?"
+        shopt -u nullglob
+        shopt -s failglob
       fi
     ''
 
