From: "mdevlamynck" <mdevlamynck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: follow symlink in --flake option
Date: Thu, 09 Mar 2023 10:01:21 +0000
Message-ID: <201493.rc1130751387@nixpkgs.nixlore.dev>
In-Reply-To: <201493.rc1130104622@nixpkgs.nixlore.dev>
References: <201493@nixpkgs.nixlore.dev> <201493.rc1130104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201493#discussion_r1130751387
X-GitHub-Login: mdevlamynck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -369,6 +369,11 @@ if [[ -n $flake ]]; then
>      else
>          flakeAttr="nixosConfigurations.\"$flakeAttr\""
>      fi
> +
> +    # Follow symlink if local path
> +    if [[ -e $flake ]] then
> +        flake="$(readlink -f $flake)"
> +    fi

Fair enough. In that case I should revert line 352 or this PR will introduce a breaking change.
