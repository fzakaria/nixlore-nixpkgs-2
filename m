From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos-rebuild: follow symlink in --flake option
Date: Thu, 09 Mar 2023 09:44:41 +0000
Message-ID: <201493.rc1130730876@nixpkgs.nixlore.dev>
In-Reply-To: <201493.rc1130104622@nixpkgs.nixlore.dev>
References: <201493@nixpkgs.nixlore.dev> <201493.rc1130104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201493#discussion_r1130730876
X-GitHub-Login: jtojnar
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

I do not think having just a `flake.nix` to be symlink is meaningful. Flake is [defined as a filesystem tree](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html?highlight=tree#description) so if you pass it a directory containing just a `flake.nix` symlink that will be all the pure evaluation sees (IMO a sensible behaviour).
