From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial-builders.nix: Add input argument `passthru` to makeSetupHook
Date: Sat, 13 Aug 2022 09:37:57 +0000
Message-ID: <186323.rc945119180@nixpkgs.nixlore.dev>
In-Reply-To: <186323.patch.e8a38a2f5214@nixpkgs.nixlore.dev>
References: <186323@nixpkgs.nixlore.dev> <186323.patch.e8a38a2f5214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186323#discussion_r945119180
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -523,12 +523,26 @@ rec {
> [...]
> -  makeSetupHook = { name ? "hook", deps ? [], substitutions ? {}, meta ? {} }: script:
> +  makeSetupHook = args@{ name ? "hook", deps ? [], substitutions ? {}, meta ? {}, passthru ? {} }: script:
>      runCommand name
>        (substitutions // {
>          inherit meta;
>          strictDeps = true;
> +        # TODO 2023-01, no backport: inherit passthru
> +        passthru = args.passthru or (

This way, the `{ passthru ? { } }:` will have nothing to do with the actual `passthru` passed into the derivation.

How about this
```
passthru = passthru // lib.optionalAttrs (substitutions?passthru)
  (lib.warn "makeSetupHook (name = ${lib.strings.escapeNixString name}): `substitutions.passthru` is deprecated. Please set `passthru` directly." substitutions.passthru);
```
