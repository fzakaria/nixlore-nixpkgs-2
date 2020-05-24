From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Properly add /nix/ and /nix/store/ first to layer.tar
Date: Sun, 24 May 2020 12:01:23 +0000
Message-ID: <88762.rc429629158@nixpkgs.nixlore.dev>
In-Reply-To: <88762.patch.886c92332c8c@nixpkgs.nixlore.dev>
References: <88762@nixpkgs.nixlore.dev> <88762.patch.886c92332c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88762#discussion_r429629158
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/store-path-to-layer.sh b/pkgs/build-support/docker/store-path-to-layer.sh
> @@ -30,12 +30,13 @@ mkdir -p nix/store
>  # store path to the absolute store path.
>  tarhash=$(
>    basename -a "$@" |
> -    tar -cp nix \
> +    tar -cpP nix \

Can we use long flags here? I don't know what this means without looking it up in the man page.
