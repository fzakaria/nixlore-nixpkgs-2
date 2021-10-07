From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.4 -> 8.0.6
Date: Thu, 07 Oct 2021 05:21:42 +0000
Message-ID: <140800.rc723855708@nixpkgs.nixlore.dev>
In-Reply-To: <140800.patch.d219f102bb36@nixpkgs.nixlore.dev>
References: <140800@nixpkgs.nixlore.dev> <140800.patch.d219f102bb36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140800#discussion_r723855708
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -22,8 +22,7 @@ stdenv.mkDerivation rec {
>      export NIX_CFLAGS_COMPILE+=" -D_GNU_SOURCE -DUSE_MMAP -DHAVE_DL_ITERATE_PHDR"
>    '';
>  
> -  patches = # https://github.com/ivmai/bdwgc/pull/208
> -    lib.optional stdenv.hostPlatform.isRiscV ./riscv.patch
> +  patches =
>      # boehm-gc whitelists GCC threading models
>      ++ lib.optional stdenv.hostPlatform.isMinGW ./mcfgthread.patch;

```suggestion
    lib.optional stdenv.hostPlatform.isMinGW ./mcfgthread.patch;
```
