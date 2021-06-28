From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shared-mime-info: fix cross build
Date: Mon, 28 Jun 2021 21:14:22 +0000
Message-ID: <128553.rc660121637@nixpkgs.nixlore.dev>
In-Reply-To: <128553.patch.7d2f10e8d520@nixpkgs.nixlore.dev>
References: <128553@nixpkgs.nixlore.dev> <128553.patch.7d2f10e8d520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128553#discussion_r660121637
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      gettext
>      itstool
> -  ];
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ libxml2 shared-mime-info ];

Could you please list them one per line like in the other lists?
