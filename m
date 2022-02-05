From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-openvpn/-l2tp: add dependency if built without Gnome
Date: Sat, 05 Feb 2022 18:05:08 +0000
Message-ID: <155066.rc800084089@nixpkgs.nixlore.dev>
In-Reply-To: <155066.patch.d773c65e2b41@nixpkgs.nixlore.dev>
References: <155066@nixpkgs.nixlore.dev> <155066.patch.d773c65e2b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155066#discussion_r800084089
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/l2tp/default.nix b/pkgs/tools/networking/networkmanager/l2tp/default.nix
> @@ -25,7 +25,8 @@ stdenv.mkDerivation rec {
>    buildInputs = [ networkmanager ppp ]
>      ++ lib.optionals withGnome [ gtk3 libsecret libnma ];
>  
> -  nativeBuildInputs = [ autoreconfHook libtool intltool pkg-config file findutils ];
> +  nativeBuildInputs = [ autoreconfHook libtool intltool pkg-config file findutils ]

Should be in `buildInputs` instead. Let's also add it unconditionally.
