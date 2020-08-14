From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network manager plugins (iodine/vpnc) without gnome
Date: Fri, 14 Aug 2020 18:52:09 +0000
Message-ID: <92838.rc470810586@nixpkgs.nixlore.dev>
In-Reply-To: <92838.patch.f13d54f593b4@nixpkgs.nixlore.dev>
References: <92838@nixpkgs.nixlore.dev> <92838.patch.f13d54f593b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92838#discussion_r470810586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/vpnc/default.nix b/pkgs/tools/networking/network-manager/vpnc/default.nix
> @@ -24,7 +24,8 @@ in stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [ vpnc networkmanager ]
> -    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret libnma ];
> +    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret libnma ]
> +    ++ stdenv.lib.optionals (!withGnome) [ glib ];

It should be unconditional:

https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/blob/e60f4cf06cd79ee1ec913ec277b3d0c2c90184f7/configure.ac#L98
