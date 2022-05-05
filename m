From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bats: improve package; move installCheck to passthru
Date: Thu, 05 May 2022 20:23:30 +0000
Message-ID: <170019.rc866285282@nixpkgs.nixlore.dev>
In-Reply-To: <170019.rc865619093@nixpkgs.nixlore.dev>
References: <170019@nixpkgs.nixlore.dev> <170019.rc865619093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170019#discussion_r866285282
X-GitHub-Login: SuperSandro2000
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

I mean like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/sortedcontainers/default.nix#L27-L29
