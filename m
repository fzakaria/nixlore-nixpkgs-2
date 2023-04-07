From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcl: explicit update script + makeWrapper
Date: Fri, 07 Apr 2023 21:04:51 +0000
Message-ID: <223317.rc1160963370@nixpkgs.nixlore.dev>
In-Reply-To: <223317.patch.1173a1c198b7@nixpkgs.nixlore.dev>
References: <223317@nixpkgs.nixlore.dev> <223317.patch.1173a1c198b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223317#discussion_r1160963370
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/abcl/update.sh b/pkgs/development/compilers/abcl/update.sh
> @@ -0,0 +1,5 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p nix-update curl
> +
> +new_version=$(curl https://armedbear.common-lisp.dev/ | grep abcl-src | sed 's;[^>]*>abcl-src-\(.*\).tar[^$]*;\1;' | head -n 1)

How about `svn ls https://abcl.org/svn/tags | tail -1 | tr -d /` in combination with `nix-shell -i bash -p nix-update subversion` above ?
