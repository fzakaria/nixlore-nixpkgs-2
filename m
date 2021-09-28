From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] source-han-sans: 2.001 -> 2.004
Date: Tue, 28 Sep 2021 17:27:38 +0000
Message-ID: <139789.patch.0901b41056f5@nixpkgs.nixlore.dev>
In-Reply-To: <139789@nixpkgs.nixlore.dev>
References: <139789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139789/commits/0901b41056f5dde3fb01a9998145ff8b7ca11136
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-han/default.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/source-han/default.nix b/pkgs/data/fonts/source-han/default.nix
index 7b6bef0198da..9f6947213a70 100644
--- a/pkgs/data/fonts/source-han/default.nix
+++ b/pkgs/data/fonts/source-han/default.nix
@@ -31,11 +31,29 @@ let
   };
 in
 {
-  sans = makePackage {
+  sans = let
+    rev = "2.004R";
     family = "sans";
-    description = "sans-serif";
-    rev = "2.001R";
-    sha256 = "101p8q0sagf1sd1yzwdrmmxvkqq7j0b8hi0ywsfck9w56r4zx54y";
+    Family = "Sans";
+    zip = fetchzip {
+      url = "https://github.com/adobe-fonts/source-han-${family}/releases/download/${rev}/SourceHan${Family}.ttc.zip";
+      stripRoot = false;
+      sha256 = "0z852kzb84vqk57icfaxbfxhf43awcn8w39byfypxaxigzhy78l7";
+    };
+  in stdenvNoCC.mkDerivation {
+    pname = "source-han-sans";
+    version = lib.removeSuffix "R" rev;
+
+    buildCommand = ''
+      install -m444 -Dt $out/share/fonts/opentype/source-han-sans ${zip}/SourceHanSans.ttc
+    '';
+
+    meta = {
+      description = "An open source Pan-CJK sans-serif typeface";
+      homepage = "https://github.com/adobe-fonts/source-han-${family}";
+      license = lib.licenses.ofl;
+      maintainers = with lib.maintainers; [ taku0 emily ];
+    };
   };
 
   serif = makePackage {
