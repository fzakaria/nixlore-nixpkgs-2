From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcl: explicit update script + makeWrapper
Date: Fri, 07 Apr 2023 19:41:46 +0000
Message-ID: <223317.rc1160922840@nixpkgs.nixlore.dev>
In-Reply-To: <223317.rc1150783730@nixpkgs.nixlore.dev>
References: <223317@nixpkgs.nixlore.dev> <223317.rc1150783730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223317#discussion_r1160922840
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/update.sh b/pkgs/development/compilers/abcl/update.sh
> @@ -0,0 +1,7 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix-update curl
> +
> +new_version=$(curl https://armedbear.common-lisp.dev/ | grep abcl-src | sed 's;[^>]*>abcl-src-\(.*\).tar[^$]*;\1;' | head -n 1)
> +nix-update abcl --version "$new_version"
> +
> +

This file still have extra blank lines.
