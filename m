From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Thu, 13 Jul 2023 02:19:31 +0000
Message-ID: <221540.rc1261901603@nixpkgs.nixlore.dev>
In-Reply-To: <221540.rc1140679755@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev> <221540.rc1140679755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#discussion_r1261901603
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
> @@ -0,0 +1,31 @@
> [...]
> +
> +echo "default: build"
> +for ATTR in $(nix eval --raw --impure --expr "let lib = import <nixpkgs/lib>; in lib.concatStringsSep \"\\n\" (with import $IMPORT {$ARGS}; $ATTR.constituents)")
> +do \
> +    echo "$DEST/$ATTR:; @nix-instantiate --expr '(import $IMPORT {$ARGS}).$ATTR' --add-root $DEST/$ATTR"
> +    echo "drvs: $DEST/$ATTR"
> +    echo "build: $DEST/$ATTR"
> +    echo "DRVS += $DEST/$ATTR"

682f69d5dea8
