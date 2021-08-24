From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 10:20:35 +0000
Message-ID: <135533.rc694718568@nixpkgs.nixlore.dev>
In-Reply-To: <135533.rc694714794@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev> <135533.rc694714794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694718568
X-GitHub-Login: gytis-ivaskevicius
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

I think I got a perfect solution for this:
```suggestion
        NIX_CFLAGS_COMPILE = [(args.NIX_CFLAGS_COMPILE or []) compilerFlags]";
```
