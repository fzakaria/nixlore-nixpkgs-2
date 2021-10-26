From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 26 Oct 2021 21:21:35 +0000
Message-ID: <141189.rc736931374@nixpkgs.nixlore.dev>
In-Reply-To: <141189.rc736874947@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.rc736874947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r736931374
X-GitHub-Login: piegamesde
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

> Review comments are some kind of special comments and you can't do everything with them like normal comments. Especially the comment that is attached to your review action is very special and can't be deleted for example.

I think you misunderstood what I said. Anyways.

> It is not nix' fault if you are not familiar with basic regexes.

I am, and I am especially aware of their limitations. Call me pendantic, but I am strongly reluctant to modify source code except by modifying its parsed AST. One may look at a regex and think "this looks sane", and then [something like this happens](https://github.com/NixOS/rfcs/pull/101#issuecomment-929717228).
