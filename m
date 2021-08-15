From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] runCommandNoCC -> runCommand deprecation
Date: Sun, 15 Aug 2021 15:33:58 +0000
Message-ID: <134225.rc689106521@nixpkgs.nixlore.dev>
In-Reply-To: <134225.patch.9feb144c8cc4@nixpkgs.nixlore.dev>
References: <134225@nixpkgs.nixlore.dev> <134225.patch.9feb144c8cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134225#discussion_r689106521
X-GitHub-Login: andir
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

Do we plan removal at some point in the future? Now would be the time to announce that we will drop in in ~2022.11?
