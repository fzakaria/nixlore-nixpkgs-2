From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cinnamon bulky
Date: Fri, 04 Jun 2021 07:33:30 +0000
Message-ID: <125619.rc645355267@nixpkgs.nixlore.dev>
In-Reply-To: <125619.patch.7d49ffbbe62a@nixpkgs.nixlore.dev>
References: <125619@nixpkgs.nixlore.dev> <125619.patch.7d49ffbbe62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125619#discussion_r645355267
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/bulky/default.nix b/pkgs/desktops/cinnamon/bulky/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    sed -e "s|/usr/share/locale|$out/share/locale|g"  \
> +        -e "s|/usr/share/bulky|$out/share/bulky|g" \
> +        -e "s|/usr/share/common-licenses|${common-licenses}/share/common-licenses|g" \
> +        -e "s|__DEB_VERSION__|${version}|g" \
> +        -i usr/lib/bulky/bulky.py

Couldn't this be replaced by a `substituteInPlace`?
