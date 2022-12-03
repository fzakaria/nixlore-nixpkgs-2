From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaelch: switch from qt5 to qt6
Date: Sat, 03 Dec 2022 01:16:50 +0000
Message-ID: <202042.rc1038656866@nixpkgs.nixlore.dev>
In-Reply-To: <202042.rc1038401039@nixpkgs.nixlore.dev>
References: <202042@nixpkgs.nixlore.dev> <202042.rc1038401039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202042#discussion_r1038656866
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -28,20 +31,38 @@ mkDerivation rec {
> [...]
> +    qtwayland
>    ];
>  
>    postPatch = ''
> -    substituteInPlace MediaElch.pro --replace "/usr" "$out"
> +    substituteInPlace MediaElch.pro \
> +      --replace "/usr" "$out" \
> +      --replace "lrelease" "${lib.getDev qttools}/bin/lrelease"

It should have been fixed in https://github.com/NixOS/nixpkgs/issues/202293
