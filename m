From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pjsip: add darwin support
Date: Sun, 19 Mar 2023 19:46:08 +0000
Message-ID: <220884.rc1141457993@nixpkgs.nixlore.dev>
In-Reply-To: <220884.rc1139361477@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev> <220884.rc1139361477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884#discussion_r1141457993
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -41,21 +45,28 @@ stdenv.mkDerivation rec {
> [...]
>      ++ lib.optional stdenv.isLinux alsa-lib
> -    ++ lib.optional stdenv.isDarwin AppKit;
> +    ++ lib.optionals stdenv.isDarwin [ AppKit CoreFoundation Security ];
>  
> -  preConfigure = ''
> -    export LD=$CC
> -  '';
> +

Removing this is unfortunately not possible. I've only moved it. When I tried to remove this I got:

```
       > /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: unrecognized option '-Wl,-soname,libpj.so.2'
       > /nix/store/fhzz4yrdy17czwc9i4swhlpcp445inzb-binutils-2.40/bin/ld: use the --help option for usage information
```
