From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php74Extensions.blackfire: 1.75.0 -> 1.77.0
Date: Thu, 28 Apr 2022 21:40:06 +0000
Message-ID: <170812.rc861330389@nixpkgs.nixlore.dev>
In-Reply-To: <170812.patch.2352359ff1fc@nixpkgs.nixlore.dev>
References: <170812@nixpkgs.nixlore.dev> <170812.patch.2352359ff1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170812#discussion_r861330389
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/php-probe.nix b/pkgs/development/tools/misc/blackfire/php-probe.nix
> @@ -11,29 +11,81 @@
> [...]
>      autoPatchelfHook
>    ];
>  
> -  unpackPhase = ''
> -    runHook preUnpack
> +  setSourceRoot = lib.optional stdenv.isDarwin "sourceRoot=`pwd`";
>  
> +  unpackPhase = lib.optional stdenv.isLinux ''

Same here.
