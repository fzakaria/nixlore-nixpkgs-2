From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ligo: 0.60.0 -> 0.64.2
Date: Tue, 02 May 2023 13:56:59 +0000
Message-ID: <228539.rc1182586823@nixpkgs.nixlore.dev>
In-Reply-To: <228539.patch.3584ce2fa914@nixpkgs.nixlore.dev>
References: <228539@nixpkgs.nixlore.dev> <228539.patch.3584ce2fa914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228539#discussion_r1182586823
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tezos-rust-libs/default.nix b/pkgs/development/libraries/tezos-rust-libs/default.nix
> @@ -1,37 +1,49 @@
> [...]
> +  propagatedBuildDeps = [ llvmPackages_12.libllvm ];
>  
> -  preBuild = ''
> -    mkdir .cargo
> -    mv cargo-config .cargo/config
> +  preInstall = ''
> +    mkdir -p $out/lib/tezos-rust-libs
> +    mkdir -p $out/lib/tezos-rust-libs/rust

```suggestion
    mkdir -p $out/lib/tezos-rust-libs/rust
```
I expect it to work for both directories.
