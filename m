From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotcut: 21.09.20 -> 22.12.21
Date: Fri, 03 Mar 2023 23:22:32 +0000
Message-ID: <219398.rc1125128365@nixpkgs.nixlore.dev>
In-Reply-To: <219398.patch.6c3dbb326eef@nixpkgs.nixlore.dev>
References: <219398@nixpkgs.nixlore.dev> <219398.patch.6c3dbb326eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219398#discussion_r1125128365
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -45,14 +48,12 @@ mkDerivation rec {
> [...]
> +    fftw
>    ];
>  
>    env.NIX_CFLAGS_COMPILE = "-I${mlt.dev}/include/mlt++ -I${mlt.dev}/include/mlt";
> -  qmakeFlags = [
> -    "QMAKE_LRELEASE=${lib.getDev qttools}/bin/lrelease"
> -    "SHOTCUT_VERSION=${version}"
> -    "DEFINES+=SHOTCUT_NOUPGRADE"

We have to put this into
`env.NIX_CFLAGS_COMPILE = "-DSHOTCUT_NOUPGRADE=1";`
