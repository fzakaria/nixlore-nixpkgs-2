From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Fri, 03 Dec 2021 21:02:55 +0000
Message-ID: <145296.rc762256851@nixpkgs.nixlore.dev>
In-Reply-To: <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.patch.4cf12f72b6e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r762256851
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,97 @@
> [...]
> +       => [ ]
> +       listMaintainers {}
> +       => error: listMaintainers must receive a package
> +  */
> +  listMaintainers =
> +  # Must be a package
> +  p:
> +    if isDerivation p then

I think this check is unnecessary, since it limits the usefulness of this function. For example, without this check we could also use it on modules to check which ones doesn't have maintainers.
