From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.einops: fixed tests
Date: Mon, 27 Dec 2021 14:42:59 +0000
Message-ID: <152291.rc775526269@nixpkgs.nixlore.dev>
In-Reply-To: <152291.patch.4792183a815d@nixpkgs.nixlore.dev>
References: <152291@nixpkgs.nixlore.dev> <152291.patch.4792183a815d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152291#discussion_r775526269
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
> @@ -43,8 +43,15 @@ buildPythonPackage rec {
> [...]
> +    export home_backup=$HOME
> +    export HOME=$(mktemp -d)
> +
>      nosetests -v -w tests
> +
> +    rm -rf $HOME
> +    export HOME=$home_backup
> +    unset home_backup

I'm not sure you really have to bother tidying up after yourself or setting `HOME` back to its previous setting. Many packages set `HOME` in the `checkPhase` and I'm not sure I've ever seen any bother setting it back.
