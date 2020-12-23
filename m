From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Wed, 23 Dec 2020 11:05:12 +0000
Message-ID: <107444.rc547903614@nixpkgs.nixlore.dev>
In-Reply-To: <107444.rc547892744@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.rc547892744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r547903614
X-GitHub-Login: jtojnar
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

The context is that Eelco [does not like Pandoc being in NixOS closure](https://github.com/NixOS/nixpkgs/pull/106847#issuecomment-744503875). But it has been in the closure for a long time now and I do not see much benefit trying to get rid of it during the migration period. Especially when the cost would be keeping artefacts in the repo.
