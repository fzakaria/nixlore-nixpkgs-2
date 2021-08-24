From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 10:25:48 +0000
Message-ID: <135533.rc694722064@nixpkgs.nixlore.dev>
In-Reply-To: <135533.rc694714794@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.rc694714794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694722064
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -238,4 +238,23 @@ rec {
> [...]
> +       nixpkgs.overlays = [
> +         (self: super: { stdenv = super.useTheseFlags { stdenv = super.stdenv; compilerFlags = [ "-funroll-loops" "-O3" ]; }; })
> +       ];
> +  */
> +  useTheseFlags = { stdenv, compilerFlags }:
> +    stdenv.override (old: {
> +      mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
> +        NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " ${lib.concatStringsSep " " compilerFlags}";

Can confirm:
```
nix-repl> compilerFlags = [ "-a" "-b" "-c" ]

nix-repl> " ${toString compilerFlags}"
" -a -b -c"

nix-repl> " ${lib.concatStringsSep " " compilerFlags}"
" -a -b -c"
```
