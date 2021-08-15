From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] runCommandNoCC -> runCommand deprecation
Date: Sun, 15 Aug 2021 15:56:59 +0000
Message-ID: <134225.rc689109503@nixpkgs.nixlore.dev>
In-Reply-To: <134225.rc689106521@nixpkgs.nixlore.dev>
References: <134225@nixpkgs.nixlore.dev> <134225.rc689106521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134225#discussion_r689109503
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -24,16 +24,16 @@ rec {
>    * `allowSubstitutes = false;`
>    * to a derivation’s attributes.
>    */
> -  runCommand = runCommandNoCC;
> -  runCommandLocal = runCommandNoCCLocal;
> +  runCommandNoCC = lib.warn "runCommandNoCC is deprecated. Use the equivalent runCommand function instead." runCommand;

Though, maybe link to the PR like we did for deprecating `stdenv.lib`. Not necessary though.
