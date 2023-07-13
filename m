From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 13 Jul 2023 13:10:31 +0000
Message-ID: <235024.rc1262537699@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1262295418@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1262295418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1262537699
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  configureFlags = lib.optional (!sslSupport) [ "--disable-openssl" ];

Good catch. Fixed.
