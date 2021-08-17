From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Tue, 17 Aug 2021 18:44:25 +0000
Message-ID: <134463.rc690631189@nixpkgs.nixlore.dev>
In-Reply-To: <134463.patch.f110a182a660@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev> <134463.patch.f110a182a660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#discussion_r690631189
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -31,52 +55,52 @@ rec {
> [...]
> -    { mkDerivation = args: stdenv.mkDerivation (args // {
> +  makeStaticLibraries = stdenv:
> +    stdenv.override (old: {
> +      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
>          dontDisableStatic = true;
> -      } // pkgs.lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
> +      } // lib.optionalAttrs (!(args.dontAddStaticConfigureFlags or false)) {
>          configureFlags = (args.configureFlags or []) ++ [

Just for reference, following a quick chat @Ericson2314 and I had:
For packages that unconditionally add `--enable-shared` in their `configureFlags` (for example: [`musl`](https://github.com/NixOS/nixpkgs/blob/170ea681e5807e81788e924b8259d2a08be4b48a/pkgs/os-specific/linux/musl/default.nix#L74-L80)), this will effectively add both `--enable-shared --disable-shared` to the compilation command...
