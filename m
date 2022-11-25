From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-dark-icons: fix icon theme name
Date: Fri, 25 Nov 2022 19:29:38 +0000
Message-ID: <202706.rc1032660653@nixpkgs.nixlore.dev>
In-Reply-To: <202706.rc1031933034@nixpkgs.nixlore.dev>
References: <202706@nixpkgs.nixlore.dev> <202706.rc1031933034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202706#discussion_r1032660653
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
>      license = licenses.gpl3Only;
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.nomisiv ];
> +    maintainers = with maintainers; [ nomisiv bigshaq9999 ];

You do not need to list yourself as a maintainer if you are merely sending a patch. Modifying a file don't make you "morally accountable" about the future of this package.

Indeed, the git itself already stores on the metadata the names of those who eventually sent patches to the project.

The intent of `meta.maintainers` attribute is (among many other things) to alert the maintainers of this package via the CI system.

Since you are merely sending a patch, there is no need to add yourself as maintainer.
Please remove it.
