From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libertinus: 6.9 -> 7.040
Date: Sun, 08 Aug 2021 13:29:11 +0000
Message-ID: <132297.c894798050@nixpkgs.nixlore.dev>
In-Reply-To: <132297@nixpkgs.nixlore.dev>
References: <132297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132297#issuecomment-894798050
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was downloading the source instead of the tar that contains the built files

apply this patch (with `git apply`) and it'll work, also we dont need the docs
```patch
diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
index a9417fa4abc..e36252890d9 100644
--- a/pkgs/data/fonts/libertinus/default.nix
+++ b/pkgs/data/fonts/libertinus/default.nix
@@ -1,22 +1,19 @@
-{ lib, fetchFromGitHub }:
+{ lib, fetchurl }:
 
 let
   version = "7.040";
-in fetchFromGitHub rec {
+in fetchurl rec {
   name = "libertinus-${version}";
+  url = "https://github.com/alerque/libertinus/releases/download/v${version}/Libertinus-${version}.tar.xz";
+  sha256 = "sha256-GT2kBfTCP1lf8SYG0z6iii/1482hx3uUNsPTCrM+DKQ=";
 
-  owner  = "alerque";
-  repo   = "libertinus";
-  rev    = "v${version}";
+  downloadToTemp = true;
+  recursiveHash = true;
 
   postFetch = ''
     tar xf $downloadedFile --strip=1
-    install -m444 -Dt $out/share/fonts/opentype static/OTF/*.otf
-    install -m444 -Dt $out/share/doc/${name}    *.txt
-    install -m444 -Dt $out/share/doc/${name}    *.md
-    install -m444 -Dt $out/share/doc/${name}    documentation/*
+    install -m644 -Dt $out/share/fonts/opentype static/OTF/*.otf
   '';
-  sha256 = "0i68ka4s9lkf13km6gl2wgwscamhbq792arscp5wyha7l6qycq17";
 
   meta = with lib; {
     description = "The Libertinus font family";
```
