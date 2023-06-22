From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Thu, 22 Jun 2023 08:15:15 +0000
Message-ID: <231951.rc1238170465@nixpkgs.nixlore.dev>
In-Reply-To: <231951.rc1228368521@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.rc1228368521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1238170465
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,67 @@
> [...]
> +, binutils-unwrapped
> +, sbsigntool
> +, rustPlatform
> +, fetchFromGitHub
> +, lib
> +}:
> +let
> +  uefiPkgs = import ../../../../. {

I think it doesn't mean much unless you try it on TCG-certified aarch64-uefi hardware.  OVMF specifically states that they [are not UEFI-compliant](https://github.com/tianocore/tianocore.github.io/wiki/OVMF-FAQ#are-ovmf-releases-fully-uefi-compliant).  For all we know the OVMF/qemu developers don't have access to that hardware either so they just had it default to "do the same thing x86 does, but with a different `--target=` flag".  On aarch64 the ATF loads even before any of the UEFI stuff, and they call back and forth -- it's really quite weird, like a corporate power struggle *writ firmware*.  Anyways I don't see `arm-trusted-firmware` anywhere in the derivation-closure of `nix-instantiate -A {qemu,OVMF}`, so I think they just left this stuff out.

This shouldn't be a blocker though.  Just add a comment next to the aarch64 triple that says "`# untested, might be wrong, may change`" and come back to it later when you have aarch64 TCG hardware to test on.
