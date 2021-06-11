From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: cleanup script
Date: Fri, 11 Jun 2021 00:14:38 +0000
Message-ID: <126547.rc649608540@nixpkgs.nixlore.dev>
In-Reply-To: <126547.patch.d809789f0d32@nixpkgs.nixlore.dev>
References: <126547@nixpkgs.nixlore.dev> <126547.patch.d809789f0d32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126547#discussion_r649608540
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -60,10 +59,6 @@ while [ "$#" -gt 0 ]; do
>          upgrade=1
>          upgrade_all=1
>          ;;
> -      --repair)
> -        repair=1
> -        extraBuildFlags+=("$i")

Doesn't this mean that `--repair` would have been passed through to nix-build, which does have a `--repair` option?  The `repair` variable might not have been used, but it looks like the option did something.
