From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] universal-ctags: remove incorrect use of checkFlags
Date: Wed, 23 Feb 2022 03:38:23 +0000
Message-ID: <161455.patch.86e02dc24ab5@nixpkgs.nixlore.dev>
In-Reply-To: <161455@nixpkgs.nixlore.dev>
References: <161455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161455/commits/86e02dc24ab5c8d2fe592b8bb3dc6d0b04f55664
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"units" is a Makefile target run as part of the "check" target.

"units" is not an argument to be passed to any Makefile target.
---
 pkgs/development/tools/misc/universal-ctags/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
index 19ea9c4787ce..51ea6302743a 100644
--- a/pkgs/development/tools/misc/universal-ctags/default.nix
+++ b/pkgs/development/tools/misc/universal-ctags/default.nix
@@ -42,8 +42,6 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  checkFlags = [ "units" ];
-
   meta = with lib; {
     description = "A maintained ctags implementation";
     homepage = "https://ctags.io/";
