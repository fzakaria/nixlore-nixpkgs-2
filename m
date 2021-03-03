From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 09:11:02 +0000
Message-ID: <114510.c789560116@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789560116
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for posting that, I had assumed the pkgsStatic/pkgsMusl logic would be too complicated to skim but that's actually very well-contained and self-documenting. Is the "resetting" just a matter of pkgsMusl setting `crossSystem.parsed` but not `crossSystem.isStatic`? I think it would be fairly simple to have pkgsMusl propagate `stdenv.hostPlatform.isStatic` if that behavior would be more correct.

Also, I think I understand the non-commutativity now. When pkgsMusl is native, it switches over the build system to use musl as well. I think this is because the ordinary linux stdenv is able to bootstrap with musl or glibc, so we can take the native compilation pathway as it's more reliable.

```
$ nix eval nixpkgs.stdenv.buildPlatform.isMusl                                
false
$ nix eval nixpkgs.pkgsMusl.stdenv.buildPlatform.isMusl
true
```

However, there is no native static stdenv. The static stdenv still uses a dynamic buildPlatform, and goes the cross-compilation route to produce a final static package. So pkgsMusl.pkgsStatic is cross-compiling from dynamic to static musl, while pkgsStatic.pkgsMusl triggers the `stdenv.hostPlatform != stdenv.buildPlatform` case in pkgsMusl and ends up cross-compiling from dynamic glibc to static musl. Well, actually dynamic glibc to dynamic musl, since `hostPlatform.isStatic` isn't propagated.

Primitive demo:

```bash
for set in pkgsMusl.pkgsStatic pkgsStatic.pkgsMusl; do
    for platform in buildPlatform hostPlatform; do
        x=nixpkgs.$set.stdenv.$platform
        echo $set.$platform: $(nix eval $x.config) $(nix eval $x.isStatic)
    done
done
```

```
pkgsMusl.pkgsStatic.buildPlatform: "x86_64-unknown-linux-musl" false
pkgsMusl.pkgsStatic.hostPlatform: "x86_64-unknown-linux-musl" true
pkgsStatic.pkgsMusl.buildPlatform: "x86_64-unknown-linux-gnu" false
pkgsStatic.pkgsMusl.hostPlatform: "x86_64-unknown-linux-musl" false
```

Ultimately this is all pretty tangential to the original issue, lol. I guess my conclusion is that pkgsMusl.pkgsStatic is broken due to the issue in the OP but otherwise sound and useful. Meanwhile pkgsStatic.pkgsMusl is completely busted.
