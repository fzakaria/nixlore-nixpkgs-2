From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: add qt5.qtwayland
Date: Fri, 16 Jun 2023 02:03:52 +0000
Message-ID: <238002.rc1231702693@nixpkgs.nixlore.dev>
In-Reply-To: <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
References: <238002@nixpkgs.nixlore.dev> <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238002#discussion_r1231702693
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -46,7 +47,8 @@ python3Packages.buildPythonApplication rec {
>      netifaces
>      requests
>      pyqt5
> -  ] ++ lib.optionals enableSonos [ soco ]);
> +  ] ++ lib.optionals enableSonos [ soco ])
> +  ++ [ qt5.qtwayland ];

I think `qtwayland` should go to `buildInputs` and is only needed by Linux.
