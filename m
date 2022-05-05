From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats: improve package; move installCheck to passthru
Date: Thu, 05 May 2022 17:21:15 +0000
Message-ID: <170019.rc866145903@nixpkgs.nixlore.dev>
In-Reply-To: <170019.rc865619093@nixpkgs.nixlore.dev>
References: <170019@nixpkgs.nixlore.dev> <170019.rc865619093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170019#discussion_r866145903
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -31,32 +37,99 @@ resholve.mkDerivation rec {
> [...]
> +    name = "${bats.name}-tests";
> +    installCheckInputs = [
> +      ncurses
> +      parallel # skips some tests if it can't detect
> +      flock # skips some tests if it can't detect
> +      ps
> +    ] ++ lib.optionals stdenv.isDarwin [ lsof ];
> +    inherit doInstallCheck;

This is one of the main points of the PR, so I'm inclined to push back on this without sources/reasoning. 

While this approach is rare, I don't think it's unprecedented within nixpkgs. It's also roughly aligned with the WIP recommendations in https://github.com/NixOS/rfcs/pull/119/ (specifically https://github.com/NixOS/rfcs/pull/119/files#diff-d207098de17afa3aaea2ef0e420b2b1c674b257267828c11e40928351df3e368R46-R54).
