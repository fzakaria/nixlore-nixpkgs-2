From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: usb blaster support
Date: Sat, 05 Feb 2022 08:33:10 +0000
Message-ID: <156843.rc800035034@nixpkgs.nixlore.dev>
In-Reply-To: <156843.patch.ba9b26144e0f@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev> <156843.patch.ba9b26144e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843#discussion_r800035034
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usb-blaster-udev-rules/default.nix b/pkgs/os-specific/linux/usb-blaster-udev-rules/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation rec {

```suggestion
{ lib, stdenvNoCC }:

stdenvNoCC.mkDerivation rec {
```

We're only copying files, so I think we can use a minimal `stdenv` here.
