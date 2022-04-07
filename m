From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyemu: set CC and STRIP in makeFlags
Date: Thu, 07 Apr 2022 02:07:50 +0000
Message-ID: <167537.rc844572460@nixpkgs.nixlore.dev>
In-Reply-To: <167537.patch.4623d107eb0b@nixpkgs.nixlore.dev>
References: <167537@nixpkgs.nixlore.dev> <167537.patch.4623d107eb0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167537#discussion_r844572460
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/tinyemu/default.nix b/pkgs/applications/emulators/tinyemu/default.nix
> @@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
>      openssl
>    ];
>  
> -  makeFlags = [ "DESTDIR=$(out)" "bindir=/bin" ];
> +  makeFlags = [ "DESTDIR=$(out)" "bindir=/bin" "CC:=$(CC)" "STRIP:=$(STRIP)" ];

Cosmetical:

```suggestion
  makeFlags = [ 
    "CC:=$(CC)"
    "STRIP:=$(STRIP)"
    "DESTDIR=$(out)"
    "bindir=/bin"
  ];
```
