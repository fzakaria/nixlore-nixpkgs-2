From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: index devman by default if enabled
Date: Mon, 22 Nov 2021 22:14:07 +0000
Message-ID: <139339.rc754674372@nixpkgs.nixlore.dev>
In-Reply-To: <139339.patch.2d59c66ea7e5@nixpkgs.nixlore.dev>
References: <139339@nixpkgs.nixlore.dev> <139339.patch.2d59c66ea7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139339#discussion_r754674372
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -76,6 +76,10 @@ let
>        ];
>      };
>  
> +  # list of man outputs currently active intended for use as default values
> +  # for man-related options, thus "man" is included unconditionally.
> +  activeManOutputs = [ "man" ] ++ lib.optionals cfg.devman.enable [ "devman" ];

Was not it `cfg.dev` before?
