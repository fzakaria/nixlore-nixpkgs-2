From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ricty: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:30:14 +0000
Message-ID: <601784.patch.ceae11564b4b@nixpkgs.nixlore.dev>
In-Reply-To: <601784@nixpkgs.nixlore.dev>
References: <601784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601784/commits/ceae11564b4ba315c9022d84b85f088453d77d6b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ricty/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ricty/package.nix b/pkgs/by-name/ri/ricty/package.nix
index 92e68970b69c..b7fe21d2dcfb 100644
--- a/pkgs/by-name/ri/ricty/package.nix
+++ b/pkgs/by-name/ri/ricty/package.nix
@@ -25,13 +25,19 @@ stdenv.mkDerivation rec {
     sed -i 's/fonts_directories=".*"/fonts_directories="$inconsolata $migu"/' ricty_generator.sh
   '';
 
+  nativeBuildInputs = [
+    fontforge
+    which
+  ];
+
   buildInputs = [
     google-fonts
     migu
-    fontforge
-    which
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildPhase = ''
     inconsolata=${google-fonts} migu=${migu} ./ricty_generator.sh auto
   '';
