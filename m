From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: expose -L flag
Date: Tue, 11 Jan 2022 11:48:47 +0000
Message-ID: <154514.rc782070596@nixpkgs.nixlore.dev>
In-Reply-To: <154514.patch.24367cf8275a@nixpkgs.nixlore.dev>
References: <154514@nixpkgs.nixlore.dev> <154514.patch.24367cf8275a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154514#discussion_r782070596
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -107,9 +107,12 @@ while [ "$#" -gt 0 ]; do
>          ;;
>        --flake)
>          flake="$1"
> -        flakeFlags=(--extra-experimental-features 'nix-command flakes')
> +        flakeFlags+=(--extra-experimental-features 'nix-command flakes')
>          shift 1
>          ;;
> +      -L)

this is already matched further up, a `--show-trace`
