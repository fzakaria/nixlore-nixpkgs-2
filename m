From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network manager plugins (iodine/vpnc) without gnome
Date: Fri, 14 Aug 2020 19:10:02 +0000
Message-ID: <92838.rc470818549@nixpkgs.nixlore.dev>
In-Reply-To: <92838.patch.cb1cb445e877@nixpkgs.nixlore.dev>
References: <92838@nixpkgs.nixlore.dev> <92838.patch.cb1cb445e877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92838#discussion_r470818549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/iodine/default.nix b/pkgs/tools/networking/network-manager/iodine/default.nix
> @@ -28,7 +28,8 @@ in stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [ iodine networkmanager ]
> -    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret libnma ];
> +    ++ stdenv.lib.optionals withGnome [ gtk3 libsecret libnma ]
> +    ++ stdenv.lib.optionals (!withGnome) [ glib ];

Same here: https://gitlab.gnome.org/GNOME/network-manager-iodine/-/blob/2a2aa853aac038aa46411b20ad3bb90f645ad689/src/nm-iodine-service.c#L42
