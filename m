From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 22:56:22 +0000
Message-ID: <193551.rc993959768@nixpkgs.nixlore.dev>
In-Reply-To: <193551.rc993801875@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.rc993801875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993959768
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mac-fdisk/default.nix b/pkgs/tools/system/mac-fdisk/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "68K and PowerPC Mac disk partitioning utility, Adélie Linux version";
> +    homepage = "https://git.adelielinux.org/adelie/packages/-/tree/master/user/mac-fdisk";
> +    license = with licenses; [
> +      hpnd # original license statements seems to match this
> +      gpl2Only # marked as such by many distros, Debian added this to manpages, unsure if Only or Plus

D'oh nevermind, i just found the license statement this is likely based on.

```c
/* fdisk.c -- Partition table manipulator for Linux.
 *
 * Copyright (C) 1992  A. V. Le Blanc (LeBlanc@mcc.ac.uk)
 *
 * This program is free software.  You can redistribute it and/or
 * modify it under the terms of the GNU General Public License as
 * published by the Free Software Foundation: either version 1 or
 * (at your option) any later version.
```

This is the best GPL statement I could find in the source, so `gpl1Plus` really. I still don't *quite* know why it's marked GPL-2 in various package sets (something I'm missing? maybe Gentoo & stuff don't have GPL-1?) but that's better.
