From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 1.4.0 -> unstable-2022-08-30
Date: Tue, 30 Aug 2022 08:47:31 +0000
Message-ID: <188572.rc958193969@nixpkgs.nixlore.dev>
In-Reply-To: <188572.patch.c0e72233c8ca@nixpkgs.nixlore.dev>
References: <188572@nixpkgs.nixlore.dev> <188572.patch.c0e72233c8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188572#discussion_r958193969
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -17,15 +18,21 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "sha256-F71JXgYaWAye+nlSrZvGjJ4ucvHTx3tPZHRC5QI4QiU=";
> +    sha256 = "sha256-wvlidoHalMJ60IQ0OPMpZKUZNgoqcFyRVgXdjL65oAU=";
>    };
>  
> +  # fix build with mupdf 1.20
> +  patches = [(fetchurl {
> +    url = "https://aur.archlinux.org/cgit/aur.git/plain/mupdf-1.20.patch?h=sioyek&id=35cc1e31c4659ce16655bbb27582503ce66f334c";

Upstream has fixed this and we should prefer patchs in the upstream repo instead of aur.

Bumping to that commit can be another choice.
