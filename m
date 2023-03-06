From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: hack to make ofborg maintainer pings work again
Date: Mon, 06 Mar 2023 20:20:36 +0000
Message-ID: <219821.c1456916353@nixpkgs.nixlore.dev>
In-Reply-To: <219821@nixpkgs.nixlore.dev>
References: <219821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219821#issuecomment-1456916353
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played a bit around with this, as it seemed fairly interesting.
Plus, the same issue also applies to essentially every other derivation in nixpkgs, that offloads certain things to an external file.

Considering the current variable names and structure of `pin.nix` (specifically `version` and no name collisions with other stuff in the original attrset), there seems to be another, smaller, but probably even more hacky way to archive the same:

```diff
diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
index b73fda72174..0535ada3dc9 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-web.nix
@@ -12,12 +12,12 @@
 }:
 
 let
-  pinData = lib.importJSON ./pin.json;
+  pinData = import ./pin.nix;
   noPhoningHome = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
   };
 in
-stdenv.mkDerivation rec {
+(stdenv.mkDerivation rec {
   pname = "element-web";
   inherit (pinData) version;
 
@@ -84,4 +84,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
   };
-}
+} // pinData)
```

I have no idea what horrible side effects that introduces^^
