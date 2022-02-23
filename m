From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-{lib-}src: deprecate phases
Date: Wed, 23 Feb 2022 23:28:30 +0000
Message-ID: <161533.rc813418430@nixpkgs.nixlore.dev>
In-Reply-To: <161533.patch.916a86aa2fb3@nixpkgs.nixlore.dev>
References: <161533@nixpkgs.nixlore.dev> <161533.patch.916a86aa2fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161533#discussion_r813418430
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rust-lib-src.nix b/pkgs/development/compilers/rust/rust-lib-src.nix
> @@ -1,11 +1,10 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "rust-lib-src";
> +runCommand "rust-lib-src" {
>    src = rustc.src;
> -  phases = [ "unpackPhase" "installPhase" ];
> +} ''
> +  source $stdenv/setup
> +  unpackPhase

Don't source stdenv.

```suggestion
```
