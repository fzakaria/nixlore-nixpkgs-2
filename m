From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aliases: Fallback to drv.name in `deprecationWarning`
Date: Tue, 12 Sep 2023 13:07:18 +0000
Message-ID: <254752.patch.8d628a2d0060@nixpkgs.nixlore.dev>
In-Reply-To: <254752@nixpkgs.nixlore.dev>
References: <254752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254752/commits/8d628a2d0060031fc9e9e9606e65970c8f4867e1
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some derivations currently in `aliases.nix` visibly do not
have a `pname` attribute defined.
---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fdd97f782e6b..580741b1b2e2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -46,7 +46,7 @@ let
     else
       let trailer =
         with lib; optionalString (isDerivation v)
-          ", use `${v.pname}` instead";
+          ", use `${v.pname or v.name}` instead";
       in lib.warn "`pkgs.${n}` is deprecated${trailer}" v;
 
   mapAliases = aliases:
