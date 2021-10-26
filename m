From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Tue, 26 Oct 2021 21:01:12 +0000
Message-ID: <141189.rc736916747@nixpkgs.nixlore.dev>
In-Reply-To: <141189.rc736874947@nixpkgs.nixlore.dev>
References: <141189@nixpkgs.nixlore.dev> <141189.rc736874947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141189#discussion_r736916747
X-GitHub-Login: SuperSandro2000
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

> Tip: if you use the "code review" feature instead of "add single comment", you can later remove pending comments with questions that got resolved later on.

Review comments are some kind of special comments and you can't do everything with them like normal comments. Especially the comment that is attached to your review action is very special and can't be deleted for example.

> But to answer your question in case I am interpreting the situation incorrectly, this may be the least cursed mechanism to bump a version number in the Nix package.

It is not nix' fault if you are not familiar with basic regexes.

> Simply write it to a file

No, it is not as simple as you make it here. Putting it inline makes it faster to eval and easier to update with other tools.

Also all caps bash variables are typical ENV variables for other tools to change their behavior. Variables used in scripts are for that reason most of the time lower cased to not interfere with random tools by accident.
