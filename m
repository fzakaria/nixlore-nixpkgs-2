From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquid-dsp: fix darwin build
Date: Sun, 18 Sep 2022 14:59:34 +0000
Message-ID: <191734.rc973733961@nixpkgs.nixlore.dev>
In-Reply-To: <191734.patch.b6a2280681d2@nixpkgs.nixlore.dev>
References: <191734@nixpkgs.nixlore.dev> <191734.patch.b6a2280681d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191734#discussion_r973733961
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liquid-dsp/default.nix b/pkgs/development/libraries/liquid-dsp/default.nix
> @@ -11,10 +16,10 @@ stdenv.mkDerivation rec {
>      sha256 = "0mr86z37yycrqwbrmsiayi1vqrgpjq0pn1c3p1qrngipkw45jnn0";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook ];
> +  configureFlags = lib.optionals stdenv.isDarwin [ "LIBTOOL=${cctools}/bin/libtool" ];
> +  nativeBuildInputs = [ autoreconfHook cctools ];

I think cctools is only necessary for darwin
```suggestion
  nativeBuildInputs = [ autoreconfHook ] ++ lib.optionals stdenv.isDarwin [ cctools ];
```
