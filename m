From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcanist: 20200127 -> 20200711
Date: Wed, 05 Aug 2020 22:34:45 +0000
Message-ID: <93678.rc466041370@nixpkgs.nixlore.dev>
In-Reply-To: <93678.patch.922596a99b87@nixpkgs.nixlore.dev>
References: <93678@nixpkgs.nixlore.dev> <93678.patch.922596a99b87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93678#discussion_r466041370
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
> @@ -1,53 +1,48 @@
> -{ stdenv, fetchFromGitHub, php, flex, makeWrapper }:
> +{ stdenv, fetchFromGitHub, php, flex }:
> +
> +# Make a custom wrapper. If `wrapProgram` is used, arcanist thinks .arc-wrapped is being
> +# invoked and complains about it being an unknown toolset. We could use `makeWrapper`, but
> +# then we’d need to still craft a script that does the `php libexec/arcanist/bin/...` dance
> +# anyway... So just do everything at once.
> +let makeWrapper = toolset: ''

Nit: rename to `makeArcWrapper` or something like this, so as not to risk confusing with the usual `makeWrapper`
