From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: use `hash` instead of `sha512` in update script
Date: Wed, 04 Oct 2023 18:17:51 +0000
Message-ID: <258780.rc1346283737@nixpkgs.nixlore.dev>
In-Reply-To: <258780.rc1346273964@nixpkgs.nixlore.dev>
References: <258780@nixpkgs.nixlore.dev> <258780.rc1346273964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258780#discussion_r1346283737
X-GitHub-Login: bjornfor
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

Doesn't nix-hash work? (If `hash` is incompatible with (non-experimental) Nix, then I don't think we should move nixpkgs to `hash` yet.)
