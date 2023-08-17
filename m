From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] iwona: use texlive.iwona metadata
Date: Thu, 17 Aug 2023 19:55:13 +0000
Message-ID: <249803.patch.cf5f144794a4@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803/commits/cf5f144794a4054aadc3b391661320a23f53d1ab
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iwona/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/data/fonts/iwona/default.nix b/pkgs/data/fonts/iwona/default.nix
index 0d3944b2da10..dac2db7b4fcc 100644
--- a/pkgs/data/fonts/iwona/default.nix
+++ b/pkgs/data/fonts/iwona/default.nix
@@ -1,10 +1,9 @@
 { lib, stdenvNoCC, texlive }:
 
+let src = lib.head (builtins.filter (p: p.tlType == "run") texlive.iwona.pkgs); in
 stdenvNoCC.mkDerivation {
-  pname = "iwona";
-  version = "0.995b";
-
-  src = lib.head (builtins.filter (p: p.tlType == "run") texlive.iwona.pkgs);
+  inherit (src) pname version;
+  inherit src;
 
   installPhase = ''
     runHook preInstall
@@ -17,10 +16,7 @@ stdenvNoCC.mkDerivation {
   meta = with lib; {
     description = "A two-element sans-serif typeface, created by Małgorzata Budyta";
     homepage = "https://jmn.pl/en/kurier-i-iwona/";
-    # "[...] GUST Font License (GFL), which is a free license, legally
-    # equivalent to the LaTeX Project Public # License (LPPL), version 1.3c or
-    # later." - GUST website
-    license = licenses.lppl13c;
+    inherit (src.meta) license;
     maintainers = with maintainers; [ siddharthist ];
     platforms = platforms.all;
   };
