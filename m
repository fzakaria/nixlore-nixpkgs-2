From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 06 Oct 2022 23:18:56 +0000
Message-ID: <192548.rc989552069@nixpkgs.nixlore.dev>
In-Reply-To: <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.patch.90eca1d362df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r989552069
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -61,13 +63,23 @@ in
> [...]
> +  postPatch = ''
> +    # https://github.com/gap-system/gap/issues/5015
> +    # TODO: remove after updating
> +    sed -i 's|body = fail|body = false|' pkg/atlasrep/gap/access.gi
> +
> +    # "make install" tries to install the GAP Development manual,
> +    # which is not in the tarball (Git only)
> +    sed -i 's|for book in ref tut hpc dev|for book in ref tut hpc|' Makefile.rules

Ouch! BTW, if you have the time, I always appreciate an issue report for such things ;-) -- not necessary in this case, though, I've already [submitted a fix](https://github.com/gap-system/gap/pull/5091) which should be in 4.12.1. Thanks for the other one.
