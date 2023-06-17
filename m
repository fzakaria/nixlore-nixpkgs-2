From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmalltalk-vm: flatten at the top-level, use meta.platforms
Date: Sat, 17 Jun 2023 09:22:28 +0000
Message-ID: <238117.rc1233008620@nixpkgs.nixlore.dev>
In-Reply-To: <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
References: <238117@nixpkgs.nixlore.dev> <238117.patch.db5c7e86fd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238117#discussion_r1233008620
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
> @@ -103,84 +92,102 @@ let
> [...]
> +    stdenv.mkDerivation (final:
> +      let
> +        pkgFunc = platforms.${stdenv.targetPlatform.system} or (_: _: { });
> +        prev = baseFunc {
> +          inherit vmName;
> +          platforms = builtins.attrNames platforms;
> +        } final;
> +      in prev // pkgFunc final prev);

Here `mkDerivation` is being called with a composed function rather than use `overrideAttrs` later. Using `overrideAttrs` still works, but works better than before because things like `vmName`, `scriptName`, and `platformDir` can be overriden later.
