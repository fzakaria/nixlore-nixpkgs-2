From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/types: Fix type description of bool enum values
Date: Sat, 03 Oct 2020 13:16:47 +0000
Message-ID: <99471.patch.de71ca2ebcfc@nixpkgs.nixlore.dev>
In-Reply-To: <99471@nixpkgs.nixlore.dev>
References: <99471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99471/commits/de71ca2ebcfc0c6e9bfc8c44cf2d150c0cb5a425
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously bool values would show as <bool>
---
 lib/types.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/types.nix b/lib/types.nix
index 77105740bc23..e9e45dc25c72 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -499,6 +499,7 @@ rec {
         show = v:
                if builtins.isString v then ''"${v}"''
           else if builtins.isInt v then builtins.toString v
+          else if builtins.isBool v then if v then "true" else "false"
           else ''<${builtins.typeOf v}>'';
       in
       mkOptionType rec {
