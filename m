From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Thu, 28 Oct 2021 18:58:42 +0000
Message-ID: <141189.rc738667930@nixpkgs.nixlore.dev>
In-Reply-To: <141189.rc736874947@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.rc736874947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r738667930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh b/pkgs/servers/matrix-synapse/matrix-appservice-irc/update.sh
> @@ -15,10 +15,16 @@ fi
> [...]
>  echo "matrix-appservice-irc: $CURRENT_VERSION -> $TARGET_VERSION"
>  
> -sed -i "s/#$CURRENT_VERSION/#$TARGET_VERSION/" package.json
> +# sed -i "s/#$CURRENT_VERSION/#$TARGET_VERSION/" package.json
> +rm -f package.json package-lock.json
> +wget https://github.com/matrix-org/matrix-appservice-irc/raw/$TARGET_VERSION/package.json
> +wget -O package-lock-temp.json https://github.com/matrix-org/matrix-appservice-irc/raw/$TARGET_VERSION/package-lock.json
> +echo "$TARGET_VERSION" > ./REVISION

Though that would try to update `src` as well, which isn't really working for node2nix projects.
