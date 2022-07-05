From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unzip: no-lchmod build flag
Date: Tue, 05 Jul 2022 12:59:23 +0000
Message-ID: <180172.rc913769116@nixpkgs.nixlore.dev>
In-Reply-To: <180172.rc913551642@nixpkgs.nixlore.dev>
References: <180172@nixpkgs.nixlore.dev> <180172.rc913551642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180172#discussion_r913769116
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
>      "generic"
>      "D_USE_BZ2=-DUSE_BZIP2"
>      "L_BZ2=-lbz2"
> -  ];
> +  ] ++ lib.optionals stdenv.isLinux [ "LOCAL_UNZIP=-DNO_LCHMOD" ];

Still we need a comment here.
