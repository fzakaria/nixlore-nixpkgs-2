From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaelch: switch from qt5 to qt6
Date: Fri, 02 Dec 2022 18:12:53 +0000
Message-ID: <202042.rc1038401039@nixpkgs.nixlore.dev>
In-Reply-To: <202042.patch.8b93eb9b5186@nixpkgs.nixlore.dev>
References: <202042@nixpkgs.nixlore.dev> <202042.patch.8b93eb9b5186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202042#discussion_r1038401039
X-GitHub-Login: Stunkymonkey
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

@peterhoeg and @NickCao I might need your help on this.

It compiles perfectly fine, runs fine, shows it is using the QT6 version, ...
But this line somehow feels not right for me. The path to the `lrelease` should be determined automatically and not being patched for every package. What is you opinion on this?
