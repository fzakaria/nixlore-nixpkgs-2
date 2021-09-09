From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 09 Sep 2021 21:45:31 +0000
Message-ID: <119110.c916459565@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-916459565
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin The following seems to get me further:
```diff
diff --git a/pkgs/servers/peertube/client.nix b/pkgs/servers/peertube/client.nix
index 0173ebadfaf..be5e7c6cbb0 100644
--- a/pkgs/servers/peertube/client.nix
+++ b/pkgs/servers/peertube/client.nix
@@ -1,4 +1,4 @@
-{ yarnModulesConfig, mkYarnModulesFixed, server, sources, version, nodejs, stdenv }:
+{ yarnModulesConfig, mkYarnModulesFixed, server, sources, version, nodejs, stdenv, esbuild }:
 rec {
   modules = mkYarnModulesFixed rec {
     inherit version;
@@ -13,6 +13,7 @@ rec {
     pname = "peertube-client";
     src = sources;
     buildPhase = ''
+      export ESBUILD_BINARY_PATH="${esbuild}/bin/esbuild"
       ln -s ${server.modules}/node_modules .
       cp -a ${modules}/node_modules client/
       chmod -R +w client/node_modules
diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index a3d12cb87a1..6fe070da8e9 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -3,13 +3,13 @@
 , jq, youtube-dl, nodePackages, yarn2nix-moretea }:
 
 let
-  version = "3.3.0";
+  version = "3.4.0";
 
   source = fetchFromGitHub {
     owner = "Chocobozzz";
     repo = "PeerTube";
     rev = "v${version}";
-    sha256 = "0b8i9cx53wlqw048wr62jjp5n90vawmd2sp3qzn4gb89ih5qiprv";
+    sha256 = "sha256-cYmdVBx3XBMAUWMJ7DqFtlSwLe5g6mPFPUN8GVGuHIc=";
   };
 
   patchedSource = stdenv.mkDerivation {

```
