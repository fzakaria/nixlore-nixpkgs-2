From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Tue, 11 Oct 2022 07:28:14 +0000
Message-ID: <186316.c1274213075@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1274213075
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Sandro (2022-09-17 22:19:04)
> > +assert lib.versionAtLeast nodejs.version "16.0.0";
> 
> nodejs points to 18 already

Outdated check removed :+1:

> > +      makeWrapper \
> +        '${nodejs}/bin/node' \
> +        "$out/bin/${pname}-$(basename $toolPath .js)" \
> 
> Please revert

Revert the long lines wrapping? I find it clearer and easier to work
with once wrapped, for both diffing and reading.

> > -#!/usr/bin/env nix-shell
> > -#!nix-shell -I nixpkgs=../../../ -i bash -p wget yarn2nix
> > [...]
> 
> Please keep that

> Please add an update script instead

Update script restored (and simplified due to not needing to run
`yarn2nix` manually anymore).
