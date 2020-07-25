From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] haskellPackages.termonad: use patched gi-gobject
Date: Sat, 25 Jul 2020 06:18:00 +0000
Message-ID: <93798.patch.261afea30884@nixpkgs.nixlore.dev>
In-Reply-To: <93798@nixpkgs.nixlore.dev>
References: <93798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93798/commits/261afea308843a4404acdb9e48c60a3fd1c5785e
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 336491a714a3..96e39e9ff84a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1458,7 +1458,16 @@ self: super: {
       gi-gdkpixbuf = self.gi-gdkpixbuf_2_0_24;
       gi-gio = self.gi-gio_2_0_27;
       gi-glib = self.gi-glib_2_0_24;
-      gi-gobject = self.gi-gobject_2_0_23;
+      gi-gobject =
+        let
+          patch = pkgs.fetchpatch {
+            url= "https://github.com/haskell-gi/haskell-gi/commit/a470a2662d1e854f29005b3ead983fec788b9840.diff";
+            sha256 = "09qvrn4qg8d63gix0cjyc6y1cr8vaps0wn1ic6wsddk7nvcwgr1w";
+            stripLen = 3;
+            extraPrefix = "";
+          };
+        in
+        appendPatch super.gi-gobject_2_0_23 patch;
       gi-gtk = self.gi-gtk_3_0_35;
       gi-pango = self.gi-pango_1_0_23;
       haskell-gi-base =
