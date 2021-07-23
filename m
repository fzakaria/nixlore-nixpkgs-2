From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] FIX: agdaPackages.cubical
Date: Fri, 23 Jul 2021 05:41:16 +0000
Message-ID: <131149.rc675318550@nixpkgs.nixlore.dev>
In-Reply-To: <131149.patch.46174ff46bde@nixpkgs.nixlore.dev>
References: <131149@nixpkgs.nixlore.dev> <131149.patch.46174ff46bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131149#discussion_r675318550
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -9,12 +9,14 @@ mkDerivation rec {
> [...]
> -    sha256 = "07qlp2f189jvzbn3aqvpqk2zxpkmkxhhkjsn62iq436kxqj3z6c2";
> +    rev = "d5030a9c89070255fc575add4e9f37b97e6a0c0c";
> +    sha256 = "8WIrgAyA0bwFgtEjmwlvKQ7rZB91/Ppi8zOSq/qCTKE=";
>    };
>  
>    LC_ALL = "en_US.UTF-8";
>  
> +  patches = [ ./no_werror_patch.txt ];

This should have the same effect:

```
preConfigure = ''makeFlagsArray=("AGDA_EXEC=agda -W error")'';
```
