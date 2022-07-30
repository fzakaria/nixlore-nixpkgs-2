From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: use built-in ./INSTALL
Date: Sat, 30 Jul 2022 17:13:33 +0000
Message-ID: <183949.rc933859334@nixpkgs.nixlore.dev>
In-Reply-To: <183949.patch.c9186a15a535@nixpkgs.nixlore.dev>
References: <183949@nixpkgs.nixlore.dev> <183949.patch.c9186a15a535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183949#discussion_r933859334
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
> @@ -37,8 +48,41 @@ stdenv.mkDerivation rec {
>      DarwinTools
>    ]);
>  
> -  builder = ./builder.sh;
> -  libXt_dev = libXt.dev;
> +  configurePhase = ''

When using custom `configurePhase`, decorate it with hooks:

```suggestion
  configurePhase = ''
    runHook preConfigure
```
