From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpvScripts.sponsorblock: unstable-2020-07-05 -> unstable-2021-12-23
Date: Wed, 12 Jan 2022 02:10:28 +0000
Message-ID: <154563.rc782659400@nixpkgs.nixlore.dev>
In-Reply-To: <154563.patch.e8f170c46959@nixpkgs.nixlore.dev>
References: <154563@nixpkgs.nixlore.dev> <154563.patch.e8f170c46959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154563#discussion_r782659400
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/update-sponsorblock.sh b/pkgs/applications/video/mpv/scripts/update-sponsorblock.sh
> @@ -0,0 +1,49 @@
> [...]
> +    else
> +        set -- '%s\n' "$@"
> +    fi
> +    printf "$@" >&2
> +}
> +
> +mpv_sponsorblock_old_rev=$(grep -Pom1 '(?<=\brev = ").*?(?=";)' sponsorblock.nix)
> +mpv_sponsorblock_old_version=$(grep -Pom1 '(?<=\bversion = ").*?(?=";)' sponsorblock.nix)

Can both be replaced by `nix-instantiate --strict --eval -A mpvScripts.sponsorblock.src.rev --json | jq -r` and mpvScripts.version respectively
