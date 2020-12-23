From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Wed, 23 Dec 2020 11:41:55 +0000
Message-ID: <107444.rc547917359@nixpkgs.nixlore.dev>
In-Reply-To: <107444.rc547892744@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.rc547892744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r547917359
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

Keeping both files in sync won't work. People are not aware they need to edit both files when updating docs, and these files will just diverge.

Yes, pandoc is a heavy ask, but we also build half of [firefox due to polkit rules being in javascript](https://twitter.com/zimbatm/status/1341365282888146950), so having pandoc in the build closure is a small problem - and if people want to quickly iterate on a new rebuild, disabling the manual for that local test is probably the better way forward than dumping two different and slowly diverging documentation file formats.
