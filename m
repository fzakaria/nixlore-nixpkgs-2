From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Thu, 09 Feb 2023 00:38:53 +0000
Message-ID: <215408.rc1100836524@nixpkgs.nixlore.dev>
In-Reply-To: <215408.patch.63c8961f8b14@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev> <215408.patch.63c8961f8b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#discussion_r1100836524
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/sysroot/src.nix b/pkgs/build-support/rust/sysroot/src.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation {
>    + ''
>      ${buildPackages.python3.withPackages (ps: with ps; [ toml ])}/bin/python3 ${./cargo.py}
>      mkdir -p $out/src
> -    touch $out/src/lib.rs
> +    echo '#! [no_std]' > $out/src/lib.rs

```suggestion
    echo '#![no_std]' > $out/src/lib.rs
```
would be more idiomatic, right?
