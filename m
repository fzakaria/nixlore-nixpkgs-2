From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 17:17:58 +0000
Message-ID: <248207.rc1290449932@nixpkgs.nixlore.dev>
In-Reply-To: <248207.patch.2baf2502ea9f@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev> <248207.patch.2baf2502ea9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#discussion_r1290449932
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
> @@ -1,10 +1,20 @@
> [...]
> +  #
> +  # NOTE In some cases, rlwrap prints some extra empty lines. That behavior can
> +  # break some babashka scripts. For this reason, it is disabled by default. See:
> +  # https://github.com/NixOS/nixpkgs/issues/246839
> +  # https://github.com/NixOS/nixpkgs/pull/248207
> +, withRlwrap ? false
>  }:
>  stdenv.mkDerivation (finalAttrs: {

Can we change to `stdenvNoCC.mkDerivation` here? Because we don't need C compiler for anything in this derivation.
