From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 07 Sep 2021 22:06:49 +0000
Message-ID: <137035.rc703886052@nixpkgs.nixlore.dev>
In-Reply-To: <137035.patch.468e55e6fb77@nixpkgs.nixlore.dev>
References: <137035@nixpkgs.nixlore.dev> <137035.patch.468e55e6fb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137035#discussion_r703886052
X-GitHub-Login: andir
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
> +echo -n "$TARGET_VERSION" > ./REVISION

Just give it a newline and trim / get the first line in the nix revision. That makes this part more robust to manual updates & gets rid of the editorconfig error.
