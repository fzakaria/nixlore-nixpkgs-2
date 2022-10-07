From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 15:12:39 +0000
Message-ID: <192548.rc990197097@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc989552069@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc989552069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r990197097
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

Actually, it was not clear to me that the issue you reported there was already reported; and in any case, it was not possible for you to know there was a fix IMHO. And even if: from my POV, you didn't do anything embarrassing!  I'd appreciate anyone taking the time to report a constructive issue report, even if it turns out to be solved already :-).
