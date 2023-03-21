From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Make update script atomic
Date: Tue, 21 Mar 2023 16:46:31 +0000
Message-ID: <222383.rc1143706995@nixpkgs.nixlore.dev>
In-Reply-To: <222383.patch.e31eb9a58d62@nixpkgs.nixlore.dev>
References: <222383@nixpkgs.nixlore.dev> <222383.patch.e31eb9a58d62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222383#discussion_r1143706995
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/update.sh b/pkgs/development/compilers/dart/update.sh
> @@ -73,8 +71,7 @@ declare -A LIN_PLATFORMS=( ["x86_64-linux"]="$X8664"
> [...]
>  write_for_platform "LIN_PLATFORMS" "linux"
>  
> -echo '}
> -###' >> $SRC_FILE
> +echo '}' >> $SRC_FILE
>  
> -log "Replacing version in dart/default.nix"
> -sed -i "s/$UPDATE_NIX_OLD_VERSION/$NEW_VER/g" "$MY_PATH/default.nix"

This didn't actually do anything, but was left in by accident
