From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1, refactor
Date: Sat, 13 May 2023 13:57:14 +0000
Message-ID: <231195.rc1192988591@nixpkgs.nixlore.dev>
In-Reply-To: <231195.rc1192335470@nixpkgs.nixlore.dev>
References: <231195@nixpkgs.nixlore.dev> <231195.rc1192335470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231195#discussion_r1192988591
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -21,106 +22,96 @@
> [...]
> +  ];
>  
>    installPhase = ''
> -    mkdir $out
> -    ${lndir}/bin/lndir -silent ${fhs} $out
> +    runHook preInstall
> +
> +    dpkg-deb -x $src $out

Done
