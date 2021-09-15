From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Wed, 15 Sep 2021 16:32:28 +0000
Message-ID: <137899.rc709356658@nixpkgs.nixlore.dev>
In-Reply-To: <137899.rc709344725@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev> <137899.rc709344725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#discussion_r709356658
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -42,12 +43,10 @@ mkDerivation {
>    CXXFLAGS = [
>      "-I${lib.getDev xorgserver}/include/xorg"
>      "-I${lib.getDev xf86inputsynaptics}/include/xorg"
> +    "-I${lib.getDev xf86inputevdev}/include/xorg"
> +    "-I${lib.getDev xf86inputlibinput}/include/xorg"

If you check `xorg-libinput.pc`. You'll know it's including `xorg-server`'s include dir, instead of itself. So you need to `-I` its include dir in every downstream packages.

I know `-I` is required here. I just mention another issue.
