From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: remove gtk2 null override
Date: Mon, 01 Aug 2022 20:24:44 +0000
Message-ID: <183812.rc934884446@nixpkgs.nixlore.dev>
In-Reply-To: <183812.patch.4f2dd9e0ab47@nixpkgs.nixlore.dev>
References: <183812@nixpkgs.nixlore.dev> <183812.patch.4f2dd9e0ab47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183812#discussion_r934884446
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
> @@ -51,11 +52,12 @@ stdenv.mkDerivation rec {
> [...]
> -    libmysqlclient ncurses gtk2 lz4 rdma-core
> +    libmysqlclient ncurses lz4 rdma-core
>      lua hwloc numactl readline freeipmi shadow.su
>      pmix json_c libjwt libyaml dbus libbpf
>      http-parser
> -  ] ++ lib.optionals enableX11 [ xorg.xauth ];
> +  ] ++ lib.optionals enableX11 [ xorg.xauth ]
> +  ++ lib.optionals enableGtk [ gtk2 ];

```suggestion
  ++ lib.optionals enableGtk2 [ gtk2 ];
```
