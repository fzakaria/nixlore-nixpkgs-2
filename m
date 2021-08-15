From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] runCommandNoCC -> runCommand deprecation
Date: Sun, 15 Aug 2021 15:41:43 +0000
Message-ID: <134225.rc689107517@nixpkgs.nixlore.dev>
In-Reply-To: <134225.rc689106521@nixpkgs.nixlore.dev>
References: <134225@nixpkgs.nixlore.dev> <134225.rc689106521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134225#discussion_r689107517
X-GitHub-Login: roberth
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

I'd say it announces itself. No need to use up more brain bandwidth than necessary.
