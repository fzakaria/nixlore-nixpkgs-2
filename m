From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fragments: 2.0.2 -> 2.1; unbreak
Date: Sat, 11 Mar 2023 15:15:24 +0000
Message-ID: <220618.rc1133101421@nixpkgs.nixlore.dev>
In-Reply-To: <220618.patch.d155c6b92d1b@nixpkgs.nixlore.dev>
References: <220618@nixpkgs.nixlore.dev> <220618.patch.d155c6b92d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220618#discussion_r1133101421
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -31,24 +30,23 @@ let
> [...]
> -    patchShebangs build-aux/meson/postinstall.py
> -  '';
> -
> +  # https://github.com/gtk-rs/gtk4-rs/issues/1201
> +  patches = [ ./gtk4-rs.patch ];
>    cargoDeps = rustPlatform.fetchCargoTarball {
>      inherit src;
> +    patches = [ ./gtk4-rs.patch ];

Or just inherit patches?
