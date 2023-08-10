From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 17:25:40 +0000
Message-ID: <248207.rc1290458078@nixpkgs.nixlore.dev>
In-Reply-To: <248207.rc1290449932@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev> <248207.rc1290449932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#discussion_r1290458078
X-GitHub-Login: jlesquembre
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

Done, that makes sense. Honestly, I never used `stdenvNoCC.mkDerivation` before, and now I'm realizing that it makes more sense to use that one for almost all the derivations I wrote.
