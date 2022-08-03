From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 14:47:17 +0000
Message-ID: <184978.rc936758753@nixpkgs.nixlore.dev>
In-Reply-To: <184978.rc936610002@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.rc936610002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r936758753
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/update.sh b/pkgs/applications/networking/cluster/cmctl/update.sh
> @@ -0,0 +1,49 @@
> +#!/usr/bin/env nix-shell

> @superherointj I have added an `update.sh` which is based on the [fluxcd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/fluxcd/update.sh) one. 

`fluxcd` update script is *customized* because the package required an extra field (`manifestsSha256`). The current usual way to do an update script is usually:

>  passthru.updateScript = nix-update-script { attrPath = pname; };

But it does not cover the need of updating commit hash. Maybe it could be extended to accommodate this general use case, once other packages need it too.

> Let me know if this is the approach we want to go in. 

I am more used to the manual / old school way (which is what you copied). I'd be fine about that. Still, as @SuperSandro2000 is suggesting [`nix-update`](https://github.com/Mic92/nix-update). Maybe we learn something new? Let's see.

> I am quite keen on having the commit has in the version output to have consistency in the releases version.

Understood.
