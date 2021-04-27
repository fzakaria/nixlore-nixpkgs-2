From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Tue, 27 Apr 2021 11:49:07 +0000
Message-ID: <119540.rc621132087@nixpkgs.nixlore.dev>
In-Reply-To: <119540.rc621130919@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev> <119540.rc621130919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#discussion_r621132087
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -214,6 +214,47 @@ nixBuild() {
> [...]
> +                local j="$1"; shift 1
> +                local k="$1"; shift 1
> +                evalArgs+=("$i" "$j" "$k")
> +                ;;
> +              *)
> +                buildArgs+=("$i")
> +                ;;
> +            esac

I used the style of `nixBuild` above. I'm not necessarily against this change, but it should be done for both if it is applied, IMO.
