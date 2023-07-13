From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 13 Jul 2023 09:34:07 +0000
Message-ID: <235024.rc1262295418@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.6ba492309955@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.6ba492309955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1262295418
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libevent/default.nix b/pkgs/development/libraries/libevent/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  configureFlags = lib.optional (!sslSupport) [ "--disable-openssl" ];

Since this is using `lib.optional` this results in `[ [ "--disable-openssl" ] ]`. Might as well remove the additional brackets.
