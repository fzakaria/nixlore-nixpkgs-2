From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydron: unstable-2019-02-17 -> 3.0.4
Date: Tue, 29 Dec 2020 01:36:54 +0000
Message-ID: <107810.c751916039@nixpkgs.nixlore.dev>
In-Reply-To: <107810@nixpkgs.nixlore.dev>
References: <107810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107810#issuecomment-751916039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
index 18dba9ce55e..1fd56e6fd2d 100644
--- a/pkgs/servers/hydron/default.nix
+++ b/pkgs/servers/hydron/default.nix
@@ -1,13 +1,11 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, ffmpeg-full, graphicsmagick
-, quicktemplate, go-bindata, easyjson }:
+{ stdenv, buildGoModule, fetchFromGitHub
+, pkg-config, ffmpeg
+, graphicsmagick, quicktemplate, go-bindata, easyjson }:

-buildGoPackage rec {
+buildGoModule rec {
   pname = "hydron";
   version = "3.0.4";

-  goPackagePath = "github.com/bakape/hydron";
-  goDeps = ./deps.nix;
-
   src = fetchFromGitHub {
     owner = "bakape";
     repo = "hydron";
@@ -15,9 +13,13 @@ buildGoPackage rec {
     sha256 = "BfMkKwz7ITEnAIMGUHlBH/Dn9yLjWKoqFWupPo1s2cs=";
   };

-  nativeBuildInputs = [ pkgconfig go-bindata ];
+  vendorSha256 = "1ngig5zw0gf1mkjjsfvvn09rncb36rg274cbi3glp8wzfcr8aip3";

-  buildInputs = [ ffmpeg-full graphicsmagick quicktemplate easyjson ];
+  runVend = true;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ ffmpeg ];

   meta = with stdenv.lib; {
     homepage = "https://github.com/bakape/hydron";
```
