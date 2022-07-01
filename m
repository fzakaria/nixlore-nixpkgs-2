From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.colord: fix build
Date: Fri, 01 Jul 2022 14:31:04 +0000
Message-ID: <179682.rc912015947@nixpkgs.nixlore.dev>
In-Reply-To: <179682.rc911525805@nixpkgs.nixlore.dev>
References: <179682@nixpkgs.nixlore.dev> <179682.rc911525805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179682#discussion_r912015947
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colord/default.nix b/pkgs/tools/misc/colord/default.nix
> @@ -83,11 +85,10 @@ stdenv.mkDerivation rec {
> [...]
>      lcms2
>      libgudev
> -    polkit
>      sane-backends
>      sqlite
>      systemd
> -  ];
> +  ] ++ lib.optional enableDaemon polkit;

I preferred it as it was, but I've made the change.
