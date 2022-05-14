From: "cirkku" <81242398+cirkku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix sha256 and rev and patch install scripts
Date: Sat, 14 May 2022 22:48:25 +0000
Message-ID: <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
In-Reply-To: <173069@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069/commits/492df93ca74fdd5c43978d47bbec33518b891bbf
X-GitHub-Login: cirkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/colloid/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
index a8d8d131f5f5..1632b998709c 100644
--- a/pkgs/data/themes/colloid/default.nix
+++ b/pkgs/data/themes/colloid/default.nix
@@ -7,6 +7,7 @@
 , sassc
 , tweaks ? [ ] 
 , jdupes
+, bash
 }:
 let
   validTweaks = [ "compact" "nord" "rimless" "normal" "dracula" ];
@@ -24,17 +25,18 @@ in
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = pname;
-      rev = "release_${version}";
-      sha256 = "1fbj9c3n749na214b707xyh3ya9fw57q80g0xllgj36fgzy06h13";
+      rev = "2c674203ab19776dd8b8dd74d88e239d89fbcf61";
+      sha256 = "pdc5lRFT3xiLCGLxhBXTUGkbqEqr5/e3nrQrlx2qIOg=";
       name = "pname";
       };
 
   nativeBuildInputs = [ jdupes sassc ];
-  buildInputs = [ gnome-themes-extra ];
+  buildInputs = [ bash gnome-themes-extra ];
   propagatedUserEnvPkgs = [ gtk-engine-murrine ];
 
   preInstall = ''
     mkdir -p $out/share/themes
+    patchShebangs ./install.sh ./gtkrc.sh ./build.sh ./clean-old-theme.sh
   '';
 
   installPhase = ''
