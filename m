From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gammu: fix script dependencies on bash and dialog
Date: Thu, 10 Nov 2022 07:30:37 +0000
Message-ID: <199581.rc1018736783@nixpkgs.nixlore.dev>
In-Reply-To: <199581.rc1018440543@nixpkgs.nixlore.dev>
References: <199581@nixpkgs.nixlore.dev> <199581.rc1018440543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199581#discussion_r1018736783
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gammu/default.nix b/pkgs/applications/misc/gammu/default.nix
> @@ -17,15 +17,23 @@ stdenv.mkDerivation rec {
> [...]
>  
>    strictDeps = true;
>  
>    buildInputs = [ bluez libusb1 curl gettext sqlite libiconv ]
>    ++ optionals dbiSupport [ libdbi libdbiDrivers ]
> -  ++ optionals postgresSupport [ postgresql ];
> +  ++ optionals postgresSupport [ postgresql ]
> +  ++ optionals strictDeps [ bash ];

Done.
