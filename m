From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] haskellPackages.termonad: fix up the harfbuzz override to have the correct pkgconfig-depends
Date: Sat, 25 Jul 2020 06:18:01 +0000
Message-ID: <93798.patch.019c41307ac8@nixpkgs.nixlore.dev>
In-Reply-To: <93798@nixpkgs.nixlore.dev>
References: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798/commits/019c41307ac8ae73ba510de965ded5d953288675
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 96e39e9ff84a..28f97ba12080 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1458,6 +1458,11 @@ self: super: {
       gi-gdkpixbuf = self.gi-gdkpixbuf_2_0_24;
       gi-gio = self.gi-gio_2_0_27;
       gi-glib = self.gi-glib_2_0_24;
+      gi-harfbuzz = overrideCabal super.gi-harfbuzz (oldAttrs: {
+        postUnpack = (oldAttrs.postUnpack or "") + ''
+          substituteInPlace gi-harfbuzz-*/gi-harfbuzz.cabal --replace 'pkgconfig-depends: harfbuzz >= 1' 'pkgconfig-depends: harfbuzz >= 1, harfbuzz-gobject'
+        '';
+      });
       gi-gobject =
         let
           patch = pkgs.fetchpatch {
