From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Tue, 25 Jul 2023 22:53:23 +0000
Message-ID: <221540.rc1274195069@nixpkgs.nixlore.dev>
In-Reply-To: <221540.rc1274162047@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev> <221540.rc1274162047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#discussion_r1274195069
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
> @@ -0,0 +1,44 @@
> [...]
> +
> +readonly DEST IMPORT TOPLEVEL_ATTR ARGS
> +
> +echo "default: build"
> +ATTRS=$(nix eval --raw --impure --expr "let lib = import <nixpkgs/lib>; in lib.concatStringsSep \"\\n\" (with import $IMPORT {$ARGS}; $TOPLEVEL_ATTR.constituents)")
> +for ATTR in $ATTRS; do
> +    cat << EOF
> +$DEST/$ATTR:; @nix-instantiate --expr '(import $IMPORT {$ARGS}).$ATTR' --add-root $DEST/$ATTR

I actually don't know if `@Q` works on macos, their bash is pretty old. Needs double checking
