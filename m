From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh: When installed via nix-env on linux server, client returns "The locale requested by LANG=en_US.UTF-8 isn't available here"
Date: Mon, 14 Dec 2020 09:34:53 +0000
Message-ID: <90523.c744311061@nixpkgs.nixlore.dev>
In-Reply-To: <90523@nixpkgs.nixlore.dev>
References: <90523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90523#issuecomment-744311061
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, adding the following to .zshenv or .profile fixes the issue:

``` bash
export LOCALE_ARCHIVE=/usr/lib/locale/locale-archive
```

Unless there's a good reason to wrap mosh-server to point to the nix LOCALE_ARCHIVE, I added thi to the wiki for now and am closing the issue. For posterity, here is what the patch would look like to wrap mosh-server (I didn't submit a PR for this, since it only affects non-nixos systems.

```patch
diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
index dba75400f6f..7413d0489f6 100644
--- a/pkgs/tools/networking/mosh/default.nix
+++ b/pkgs/tools/networking/mosh/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchurl, fetchpatch, zlib, protobuf, ncurses, pkgconfig
 , makeWrapper, perlPackages, openssl, autoreconfHook, openssh, bash-completion
-, libutempter ? null, withUtempter ? stdenv.isLinux }:
+, libutempter ? null, withUtempter ? stdenv.isLinux, glibcLocales }:

 stdenv.mkDerivation rec {
   pname = "mosh";
@@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
   configureFlags = [ "--enable-completion" ] ++ lib.optional withUtempter "--with-utempter";

   postInstall = ''
-      wrapProgram $out/bin/mosh --prefix PERL5LIB : $PERL5LIB
+      wrapProgram $out/bin/mosh --prefix PERL5LIB : $PERL5LIB;
+      wrapProgram $out/bin/mosh-server --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive;
   '';

   CXXFLAGS = stdenv.lib.optionalString stdenv.cc.isClang "-std=c++11";
~
```
