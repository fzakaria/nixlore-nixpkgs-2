From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] raspberry pi packages: pass through version info for auto-updates, first batch of auto-updates
Date: Mon, 02 May 2022 19:57:54 +0000
Message-ID: <171308.rc863144049@nixpkgs.nixlore.dev>
In-Reply-To: <171308.patch.b20d3fa4e741@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev> <171308.patch.b20d3fa4e741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308#discussion_r863144049
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
> @@ -1,15 +1,21 @@
>  { stdenvNoCC, lib, fetchFromGitHub, makeWrapper
>  , python3, binutils-unwrapped, findutils, kmod, pciutils, libraspberrypi
>  }:
> +
> +let verinfo = {
> +  version = "2022-04-26";

unstable label dropped intentionally. They don't tag the repo reliably, the stable builds are just published into the stable/ directory which is what my script picks out of.
