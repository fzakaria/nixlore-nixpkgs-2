From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.6.6 -> 2.7.1
Date: Thu, 14 Apr 2022 09:08:56 +0000
Message-ID: <166010.rc850244746@nixpkgs.nixlore.dev>
In-Reply-To: <166010.patch.4db7ee21d700@nixpkgs.nixlore.dev>
References: <166010@nixpkgs.nixlore.dev> <166010.patch.4db7ee21d700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166010#discussion_r850244746
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -95,26 +88,20 @@ stdenv.mkDerivation rec {
> [...]
> -    yubikey-personalization
>      zlib
>    ]
> -  ++ optional withKeePassKeeShareSecure quazip
> -  ++ optional stdenv.isDarwin qtmacextras
> -  ++ optional (stdenv.isDarwin && withKeePassTouchID)
> -    darwin.apple_sdk.frameworks.LocalAuthentication;
> +  ++ optionals stdenv.isLinux [ libusb1 pcsclite ]

```suggestion
  ++ optional stdenv.isLinux libusb1
```
