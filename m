From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-iodine: 2019-11-05 -> 2022-07-28
Date: Fri, 09 Jun 2023 19:54:06 +0000
Message-ID: <227788.rc1224708786@nixpkgs.nixlore.dev>
In-Reply-To: <227788.rc1224683328@nixpkgs.nixlore.dev>
References: <227788@nixpkgs.nixlore.dev> <227788.rc1224683328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227788#discussion_r1224708786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/iodine/default.nix b/pkgs/tools/networking/networkmanager/iodine/default.nix
> @@ -1,34 +1,33 @@
> [...]
> -      url = "https://gitlab.gnome.org/GNOME/network-manager-iodine/merge_requests/2.patch";
> -      sha256 = "108pkf0mddj32s46k7jkmpwcaq2ylci4dqpp7wck3zm9q2jffff2";
> -    })
>    ];
>  
>    buildInputs = [ iodine networkmanager glib ]
> -    ++ lib.optionals withGnome [ gtk3 libsecret libnma ];
> +    ++ lib.optionals withGnome [ gtk3 gtk4 libsecret libnma-gtk4 ];

Actually, the GTK 4 part is not yet needed: https://github.com/NixOS/nixpkgs/pull/227788#discussion_r1174629562
