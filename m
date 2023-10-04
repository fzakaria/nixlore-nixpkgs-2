From: "BlankParticle" <BlankParticle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: use `hash` instead of `sha512` in update script
Date: Wed, 04 Oct 2023 18:10:59 +0000
Message-ID: <258780.rc1346276316@nixpkgs.nixlore.dev>
In-Reply-To: <258780.rc1346273964@nixpkgs.nixlore.dev>
References: <258780@nixpkgs.nixlore.dev> <258780.rc1346273964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258780#discussion_r1346276316
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/update.sh b/pkgs/applications/audio/spotify/update.sh
> @@ -38,13 +38,14 @@ snap_info=($(
>  # "revision" is the actual version identifier on snapcraft, the "version" is
>  # just for human consumption. Revision is just an integer that gets increased
>  # by one every (stable or unstable) release.
> +
>  revision="${snap_info[0]}"
> -sha512="${snap_info[1]}"
> +# We need to escape the slashes
> +hash="$(nix hash to-sri --type sha512 ${snap_info[1]} | sed 's/\//\\\//g')"

how should I convert the hash then? 
The package is already using `hash` and we can't use the `sha512` hash from `snap_info` without converting it to SRI
