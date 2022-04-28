From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74Extensions.blackfire: 1.75.0 -> 1.77.0
Date: Thu, 28 Apr 2022 21:40:00 +0000
Message-ID: <170812.rc861330347@nixpkgs.nixlore.dev>
In-Reply-To: <170812.patch.2352359ff1fc@nixpkgs.nixlore.dev>
References: <170812@nixpkgs.nixlore.dev> <170812.patch.2352359ff1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170812#discussion_r861330347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
> @@ -11,29 +11,81 @@
> [...]
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [
>      dpkg
>      autoPatchelfHook
>    ];
>  
> -  unpackPhase = ''
> -    runHook preUnpack
> +  setSourceRoot = lib.optional stdenv.isDarwin "sourceRoot=`pwd`";

`lib.optional` is for lists. I would either move this to `if-then-else` inside `unpackPhase`, or use `` if stdenv.isDarwin then "sourceRoot=`pwd`" else null `` here. Though is not that the default?
