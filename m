From: "landorg" <landorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitwig Studio 4.0.1: can't open gtk file dialog
Date: Mon, 23 Aug 2021 13:19:26 +0000
Message-ID: <133554.c903761003@nixpkgs.nixlore.dev>
In-Reply-To: <133554@nixpkgs.nixlore.dev>
References: <133554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133554#issuecomment-903761003
X-GitHub-Login: landorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do the same thing and I noticed that the exact error message changed to:
```
Caused by: java.io.IOException: Cannot run program "/nix/store/x3w6048pvcpqqyifgrh00l0cdqvxm1px-bitwig-studio-4.0.1/libexec/bin/show-file-dialog-gtk3": error=2, No such file or directory
```
but I can still run `/nix/store/x3w6048pvcpqqyifgrh00l0cdqvxm1px-bitwig-studio-4.0.1/libexec/bin/show-file-dialog-gtk3`.
Not sure what that means.

**EDIT:**
I've found in another package that they do run patchelf on jspawnhelper. I've added also this to the postFixup:
```nix
    find $out -type f -executable -name 'jspawnhelper' | \
    while IFS= read -r f ; do
      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
    done
```
and that made it work.
Not sure if this is the most elegant way to do it but I can open a PR and we can discuss that there.
Thanks :)
