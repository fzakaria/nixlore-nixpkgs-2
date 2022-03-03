From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Thu, 03 Mar 2022 23:28:21 +0000
Message-ID: <161158.rc819147858@nixpkgs.nixlore.dev>
In-Reply-To: <161158.rc816846232@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev> <161158.rc816846232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r819147858
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -17,6 +17,11 @@ rec {
>      isAarch32      = { cpu = { family = "arm"; bits = 32; }; };
>      isAarch64      = { cpu = { family = "arm"; bits = 64; }; };
>      isMips         = { cpu = { family = "mips"; }; };
> +    isMips32       = { cpu = { family = "mips"; bits = 32; }; };
> +    isMips64       = { cpu = { family = "mips"; bits = 64; }; };
> +    isMips64n32    = { cpu = { family = "mips"; }; abi = { abi = "n32"; }; };
> +    isMips64n64    =[{ cpu = { family = "mips"; }; abi = { abi = "64";  };  }
> +                     { cpu = { family = "mips"; bits = 64; }; abi = { name = "musl";  };  } ];

> I seem to remember this coming up as well while building `glibc`.

Ah yes, I stumbled across it again.

For posterity, to reproduce this issue, grab https://github.com/a-m-joseph/nixpkgs/tree/mips64el-support-first-steps-glibc-needs-to-parse-without-64-in-arch and then:

```
nix-build . -A pkgs.pkgsCross.mips64el-linux-gnuabi64.pkgsStatic.nix_2_4
```

... the build of `/nix/store/c36jzwynkpm4bp2ji1p2nszh5lm0rkp4-glibc-static-mips64el-unknown-linux-muslabi64-2.33-108.drv` will give you:

```
This configuration not matched in ../abi-tags
```
