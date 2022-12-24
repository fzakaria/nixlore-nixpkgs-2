From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferdium: add support of wayland
Date: Sat, 24 Dec 2022 13:10:26 +0000
Message-ID: <207076.rc1056820243@nixpkgs.nixlore.dev>
In-Reply-To: <207076.rc1056696158@nixpkgs.nixlore.dev>
References: <207076@nixpkgs.nixlore.dev> <207076.rc1056696158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207076#discussion_r1056820243
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
> @@ -66,12 +76,31 @@ stdenv.mkDerivation rec {
>      cups
>      expat
>      stdenv.cc.cc
> -  ];
> +  ] ++ lib.optionals enableWayland [ wayland pipewire ];

@SuperSandro2000 shall I remove all reference to enableWayland bool ?
