From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhd2vl: fix build error
Date: Tue, 01 Jun 2021 11:51:19 +0000
Message-ID: <125133.rc643030428@nixpkgs.nixlore.dev>
In-Reply-To: <125133.patch.e7235d863c39@nixpkgs.nixlore.dev>
References: <125133@nixpkgs.nixlore.dev> <125133.patch.e7235d863c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125133#discussion_r643030428
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
> @@ -30,16 +30,17 @@ stdenv.mkDerivation rec {
> [...]
> -    which
>    ];
>  
>    installPhase = ''
> -    mkdir -p $out/bin
> -    cp src/vhd2vl $out/bin/
> +    runHook preInstall
> +    install -D -m755 src/vhd2vl $out/bin/vdh2vl

```suggestion
    install -D -m755 src/vhd2vl $out/bin/vhd2vl
```
