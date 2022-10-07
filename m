From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 14:48:03 +0000
Message-ID: <192548.rc990173200@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989552069@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989552069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990173200
X-GitHub-Login: collares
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

I normally submit issues for such things, I was just feeling a bit embarrassed for reporting an already-reported problem before :)
