From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Wed, 23 Dec 2020 10:38:57 +0000
Message-ID: <107444.rc547892744@nixpkgs.nixlore.dev>
In-Reply-To: <107444.patch.d1e6d9532778@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.patch.d1e6d9532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r547892744
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/md-to-db.sh b/nixos/doc/manual/md-to-db.sh
> @@ -0,0 +1,32 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -I nixpkgs=channel:nixpkgs-unstable -i bash -p pandoc
> +
> +# This script is temporarily needed while we transition the manual to
> +# CommonMark. It converts the .md files in the regular manual folder
> +# into DocBook files in the from_md folder.

I don't understand how this is used. This doesn't seem to be called anywhere in the build process.

Do we really want to keep the same manual pages in both docbook and md around in the repo at the same time, and ask everyone doing changes to manually keep them in sync?

Can't we consume `.md` files where things are already converted, and `.xml` where not, like in `doc/languages-frameworks`?
