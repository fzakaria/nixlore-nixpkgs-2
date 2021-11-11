From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Thu, 11 Nov 2021 21:42:52 +0000
Message-ID: <144452.rc747835577@nixpkgs.nixlore.dev>
In-Reply-To: <144452.rc747504745@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev> <144452.rc747504745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#discussion_r747835577
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -197,4 +211,8 @@ stdenv.mkDerivation {
> [...]
>      priority = 10;
>    };
> -}
> +} // lib.optionalAttrs stdenv.targetPlatform.isXtensa {
> +  postPatch = ''
> +    cp -RT ${espressifXtensaOverlays stdenv.targetPlatform}/binutils .
> +  '';
> +})

Plan is to submit a separate PR targeting staging (see --disable-gdb TODO above)
