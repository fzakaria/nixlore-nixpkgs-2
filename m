From: "Jayesh Bhoot" <jayesh@bhoot.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fira-code: add static fonts
Date: Sat, 15 Oct 2022 05:32:01 +0000
Message-ID: <196087.patch.74ad316750fb@nixpkgs.nixlore.dev>
In-Reply-To: <196087@nixpkgs.nixlore.dev>
References: <196087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196087/commits/74ad316750fbe2673c6bc71a25980225368dadca
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install both static and variable fonts because some programs don't load the variable version of Fira Code *Retina*.

e.g., even if the instructions given here (https://github.com/tonsky/FiraCode/wiki/VS-Code-Instructions#font-weights) to set Retina weight for the variable version of Fira Code Retina are applied, VS Code does not really load Retina weight on *Linux* at least.
---
 pkgs/data/fonts/fira-code/default.nix | 30 +++++++++++++++------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/data/fonts/fira-code/default.nix b/pkgs/data/fonts/fira-code/default.nix
index 8bdc411a7eb3..7da17f42a571 100644
--- a/pkgs/data/fonts/fira-code/default.nix
+++ b/pkgs/data/fonts/fira-code/default.nix
@@ -1,20 +1,24 @@
-{ lib, fetchzip }:
+{ stdenv, lib, fetchzip }:
 
-let
+stdenv.mkDerivation rec {
+  pname = "fira-code";
   version = "6.2";
-in fetchzip {
-  name = "fira-code-${version}";
-
-  url = "https://github.com/tonsky/FiraCode/releases/download/${version}/Fira_Code_v${version}.zip";
+  src = fetchzip {
+    url = "https://github.com/tonsky/FiraCode/releases/download/${version}/Fira_Code_v${version}.zip";
+    stripRoot = false;
+    sha256 = "sha256-UHOwZL9WpCHk6vZaqI/XfkZogKgycs5lWg1p0XdQt0A=";
+  };
 
-  # only extract the variable font because everything else is a duplicate
-  postFetch = ''
-    mkdir -p $out/share/fonts
-    unzip -j $downloadedFile '*-VF.ttf' -d $out/share/fonts/truetype
+  # extract both static and variable fonts because
+  # programs like VS Code don't load the variable version of Fira Code *Retina*
+  # without fiddling.
+  installPhase = ''
+    source $stdenv/setup
+    dst="$out/share/fonts/truetype"
+    mkdir -p $dst
+    cp $src/ttf/* $src/variable_ttf/* $dst/
   '';
 
-  sha256 = "0l02ivxz3jbk0rhgaq83cqarqxr07xgp7n27l0fh8fbgxwi52djl";
-
   meta = with lib; {
     homepage = "https://github.com/tonsky/FiraCode";
     description = "Monospace font with programming ligatures";
@@ -24,7 +28,7 @@ in fetchzip {
       combinations.
     '';
     license = licenses.ofl;
-    maintainers = [ maintainers.rycee ];
+    maintainers = [ maintainers.rycee maintainers.jayesh-bhoot ];
     platforms = platforms.all;
   };
 }
