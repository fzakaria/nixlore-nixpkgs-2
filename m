From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager-openvpn/-l2tp: add dependency if built without Gnome
Date: Sat, 05 Feb 2022 18:04:41 +0000
Message-ID: <155066.rc800084047@nixpkgs.nixlore.dev>
In-Reply-To: <155066.patch.7a2f565909d8@nixpkgs.nixlore.dev>
References: <155066@nixpkgs.nixlore.dev> <155066.patch.7a2f565909d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155066#discussion_r800084047
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/openvpn/default.nix b/pkgs/tools/networking/networkmanager/openvpn/default.nix
> @@ -20,7 +20,7 @@ in stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [ openvpn networkmanager ]
> -    ++ lib.optionals withGnome [ gtk3 libsecret libnma ];
> +    ++ (if withGnome then [ gtk3 libsecret libnma ] else [ glib ]);

Let's just add `glib` unconditionally if it's always needed (it won't clash with one propagated from `gtk3`).
