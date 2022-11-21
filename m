From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 21 Nov 2022 10:25:24 +0000
Message-ID: <202015.rc1027831351@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1027822745@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1027822745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1027831351
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -40,15 +53,27 @@ in gcc11Stdenv.mkDerivation {
> [...]
>      # Disable network operations
>      "-DENABLE_TIME_ZONE_DATABASE_DOWNLOAD=false"
>      "-DENABLE_UNICODE_DATABASE_DOWNLOAD=false"
>    ];
>  
> +  preConfigure = ''
> +    export cmakeFlags="$cmakeFlags -DSERENITY_SOURCE_DIR=$PWD/serenity"
> +  '';

@jiegec Neither, `${placeholder "src"}` points to the unpatched (and unpatchable) source.
