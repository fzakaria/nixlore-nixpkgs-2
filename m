From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: Fix Clang build (though not tests)
Date: Sat, 15 Oct 2022 00:04:29 +0000
Message-ID: <195980.c1279602894@nixpkgs.nixlore.dev>
In-Reply-To: <195980@nixpkgs.nixlore.dev>
References: <195980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195980#issuecomment-1279602894
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like they haven't added a configure option to remove the -Werror, but we can sed it out like gentoo does. https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-libs/elfutils/elfutils-0.187.ebuild

```diff
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs tests/*.sh
+    sed -i s/-Werror//g */Makefile.in
   '';
 
   outputs = [ "bin" "dev" "out" "man" ];
```
