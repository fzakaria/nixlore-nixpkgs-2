From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamatool: init at 0.1
Date: Wed, 31 May 2023 20:52:56 +0000
Message-ID: <234949.rc1212298647@nixpkgs.nixlore.dev>
In-Reply-To: <234949.patch.e82756d4f502@nixpkgs.nixlore.dev>
References: <234949@nixpkgs.nixlore.dev> <234949.patch.e82756d4f502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234949#discussion_r1212298647
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/tamatool/default.nix b/pkgs/applications/emulators/tamatool/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, SDL2
> +, SDL2_image
> +
> +# Optionally bundle a ROM file
> +, rom ? null
> +}:
> +
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe

Cheers.
