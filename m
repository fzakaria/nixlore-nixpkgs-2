From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 14:49:57 +0000
Message-ID: <147429.rc757559739@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757160682@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757559739
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -57,7 +60,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs =
>      [ zlib pam libcap_ng ]
> -    ++ lib.filter (p: p != null) [ ncurses systemd ];
> +    ++ lib.filter (p: p != null) [ ncurses systemd ]
> +    ++ lib.optional stdenv.hostPlatform.isStatic [ audit ];

Fixed.
