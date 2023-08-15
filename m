From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.12.1 -> 1.13.0
Date: Tue, 15 Aug 2023 09:40:01 +0000
Message-ID: <249056.c1678667381@nixpkgs.nixlore.dev>
In-Reply-To: <249056@nixpkgs.nixlore.dev>
References: <249056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249056#issuecomment-1678667381
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Say if you need help.

Surely could use some.

Adding ld flags as such can make it build, but still cannot run with broken rpaths.
```diff
-- a/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/fluffychat/default.nix
@@ -1,6 +1,8 @@
 { lib
 , fetchFromGitHub
 , imagemagick
+, mesa
+, libdrm
 , flutter
 , makeDesktopItem
 , gnome
@@ -47,6 +49,8 @@ flutter.buildFlutterApplication rec {
       --subst-var out
   '';

+  env.NIX_LDFLAGS = "--as-needed -rpath ${lib.makeLibraryPath [ mesa libdrm ]}";
+
   meta = with lib; {
     description = "Chat with your friends (matrix client)";
     homepage = "https://fluffychat.im/";
```
