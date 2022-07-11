From: "Wanja Hentze" <wanja.hentze@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosody: use lua 5.2
Date: Mon, 11 Jul 2022 14:11:37 +0000
Message-ID: <181112.patch.c06a3121b7c2@nixpkgs.nixlore.dev>
In-Reply-To: <181112@nixpkgs.nixlore.dev>
References: <181112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181112/commits/c06a3121b7c2054a4107e9819b23058ef2b5824f
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lua version was set to 5_2_compat, which is 5.1 with some compat hacks.
As the comment indicates, this was only needed for Prosody 0.10.0,
and we're shipping 0.12.0 now, so it's about time we got rid of this.

In fact, for Prosody 0.12.0, the upstream docs at
https://prosody.im/doc/packagers#lua-versions recommend using lua 5.4.
I tried building that too, but it fails to evaluate because luadbi is marked
as broken in 5.4.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01c23ccbdd66..1166c905cc0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22123,8 +22123,6 @@ with pkgs;
   podgrab = callPackage ../servers/misc/podgrab { };
 
   prosody = callPackage ../servers/xmpp/prosody {
-    # _compat can probably be removed on next minor version after 0.10.0
-    lua = lua5_2_compat;
     withExtraLibs = [];
     withExtraLuaPackages = _: [];
   };
