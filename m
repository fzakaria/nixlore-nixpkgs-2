From: "BlankParticle" <BlankParticle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: use `hash` instead of `sha512` in update script
Date: Wed, 04 Oct 2023 18:25:14 +0000
Message-ID: <258780.rc1346291966@nixpkgs.nixlore.dev>
In-Reply-To: <258780.rc1346278094@nixpkgs.nixlore.dev>
References: <258780@nixpkgs.nixlore.dev> <258780.rc1346278094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258780#discussion_r1346291966
X-GitHub-Login: BlankParticle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/update.sh b/pkgs/applications/audio/spotify/update.sh
> @@ -38,13 +38,14 @@ snap_info=($(
> [...]
> -sha512="${snap_info[1]}"
> +# We need to escape the slashes
> +hash="$(nix hash to-sri --type sha512 ${snap_info[1]} | sed 's/\//\\\//g')"
>  upstream_version="${snap_info[2]}"
>  last_updated="${snap_info[3]}"
>  
>  echo "Latest $channel release is $upstream_version from $last_updated."
> -

What do you want me to do here, I don't get it

edit: nvm, removed the new line
