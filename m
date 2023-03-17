From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Fri, 17 Mar 2023 20:30:57 +0000
Message-ID: <221540.rc1140679106@nixpkgs.nixlore.dev>
In-Reply-To: <221540.patch.20d0901eae17@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev> <221540.patch.20d0901eae17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#discussion_r1140679106
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
> @@ -0,0 +1,31 @@
> [...]
> +IMPORT="$1"
> +shift
> +ATTR="$1"
> +shift
> +ARGS="$1"
> +
> +echo "default: build"
> +for ATTR in $(nix eval --raw --impure --expr "let lib = import <nixpkgs/lib>; in lib.concatStringsSep \"\\n\" (with import $IMPORT {$ARGS}; $ATTR.constituents)")

Move the eval outside the `for ... in` and into a variable
