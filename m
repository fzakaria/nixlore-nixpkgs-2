From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: wxwidgets: fix build on darwin
Date: Thu, 16 Dec 2021 16:13:04 +0000
Message-ID: <150908.c995963693@nixpkgs.nixlore.dev>
In-Reply-To: <150908@nixpkgs.nixlore.dev>
References: <150908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150908#issuecomment-995963693
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Additionally, the reason I only enabled darwin builds on `wxGTK30` and not `wxGTK31` is that for 3.1, the build fails on my machine with because of
> > https://github.com/NixOS/nixpkgs/blob/c81e01e9b9ce248cfd15d28926fd286efe2374f4/pkgs/development/libraries/wxwidgets/3.1/default.nix#L90
> > 
> > , with `--enable-universal-binaries` being considered an invalid option, while it worked fine for 3.0.
> 
> Usually autotools only prints warnings on seeing unknown options. What is the error that you see?

Error is here:
```
✗ nix-build $NIXPKGS -A wxGTK31
this derivation will be built:
  /nix/store/92mxyb43xk6gaiibiplyi20rx7q9mpj8-wxwidgets-3.1.4.drv
building '/nix/store/92mxyb43xk6gaiibiplyi20rx7q9mpj8-wxwidgets-3.1.4.drv'...
unpacking sources
unpacking source archive /nix/store/fj73kzws14adlvh6rhibl2mih9c37s82-source
source root is source
patching sources
applying patch /nix/store/nnd4xngbv13436vyf1sckvbw2nhd32i7-fix_assertion_using_hide_in_destroy.diff
patching file src/common/toplvcmn.cpp
Hunk #1 succeeded at 124 (offset 2 lines).
configuring
substituteStream(): WARNING: pattern 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' doesn't match anything in file 'configure'
fixing libtool script ./src/expat/expat/conftools/ltmain.sh
fixing libtool script ./src/png/ltmain.sh
fixing libtool script ./src/jpeg/ltmain.sh
fixing libtool script ./src/tiff/config/ltmain.sh
configure flags: --disable-dependency-tracking --prefix=/nix/store/c0kwgpiyc1zrflzdg9f86l2y9s08m7wr-wxwidgets-3.1.4 --disable-precomp-headers --enable-mediactrl --disable-compat28 --enable-compat30 --enable-unicode --with-opengl --with-cocoa --enable-universal-binaries --with-macosx-version-min=10.7
configure: error: unrecognized options: --enable-universal-binaries
error: builder for '/nix/store/92mxyb43xk6gaiibiplyi20rx7q9mpj8-wxwidgets-3.1.4.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/common/toplvcmn.cpp
       > Hunk #1 succeeded at 124 (offset 2 lines).
       > configuring
       > substituteStream(): WARNING: pattern 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' doesn't match anything in file 'configure'
       > fixing libtool script ./src/expat/expat/conftools/ltmain.sh
       > fixing libtool script ./src/png/ltmain.sh
       > fixing libtool script ./src/jpeg/ltmain.sh
       > fixing libtool script ./src/tiff/config/ltmain.sh
       > configure flags: --disable-dependency-tracking --prefix=/nix/store/c0kwgpiyc1zrflzdg9f86l2y9s08m7wr-wxwidgets-3.1.4 --disable-precomp-headers --enable-mediactrl --disable-compat28 --enable-compat30 --enable-unicode --with-opengl --with-cocoa --enable-universal-binaries --with-macosx-version-min=10.7
       > configure: error: unrecognized options: --enable-universal-binaries
       For full logs, run 'nix log /nix/store/92mxyb43xk6gaiibiplyi20rx7q9mpj8-wxwidgets-3.1.4.drv'.
```
