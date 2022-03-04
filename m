From: "nepet" <nepet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Fri, 04 Mar 2022 14:59:14 +0000
Message-ID: <162395.rc819643157@nixpkgs.nixlore.dev>
In-Reply-To: <162395.rc818856001@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev> <162395.rc818856001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#discussion_r819643157
X-GitHub-Login: nepet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
> @@ -27,16 +28,25 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  nativeBuildInputs = [ autogen autoconf automake gettext libtool pkg-config py3 unzip which ];
> +  # when building on darwin we need dawin.cctools to provide the correct libtool
> +  # as libwally-core detects the host as darwin and tries to add the -static
> +  # option to libtool, also we have to add the modified gsed package.
> +  nativeBuildInputs = [ autogen autoconf automake gettext pkg-config py3 unzip which ]
> +    ++ lib.optionals stdenv.isDarwin [ darwin.cctools ] ++ [ libtool ];

done
