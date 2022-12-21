From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 17:26:33 +0000
Message-ID: <207061.rc1054646351@nixpkgs.nixlore.dev>
In-Reply-To: <207061.rc1054166374@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev> <207061.rc1054166374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#discussion_r1054646351
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -71,7 +71,8 @@ let
>        ../../build-support/setup-hooks/reproducible-builds.sh
>        ../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
>        ../../build-support/setup-hooks/strip.sh
> -    ] ++ lib.optionals hasCC [ cc ];
> +    ] ++ lib.optionals hostPlatform.isLinux [ ../../build-support/setup-hooks/generate-ld-cache.sh ]

Good point this only works for Glibc
