From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realmd: init at 0.17.0
Date: Fri, 09 Jul 2021 22:35:23 +0000
Message-ID: <128464.rc667241012@nixpkgs.nixlore.dev>
In-Reply-To: <128464.rc661041575@nixpkgs.nixlore.dev>
References: <128464@nixpkgs.nixlore.dev> <128464.rc661041575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128464#discussion_r667241012
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/realmd/default.nix b/pkgs/os-specific/linux/realmd/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    sed -i '/INSTALL_PROGRAM.\+localstatedir/d' service/Makefile.am
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.freedesktop.org/realmd/realmd";
> +    description = "Service + helpers for configuring Kerberos, AD-membership and other online identities";
> +    platforms = platforms.linux;
> +    license = licenses.lgpl21;

Looks like `lgpl21Plus` to me, as:
- the [corresponding commit](https://gitlab.freedesktop.org/realmd/realmd/-/commit/e915a592d4ee3aaf98c62a4dd8c1d4b216a4291f) states:
  > Update license to LGPL v2.1
  > 
  > Since parts of the code are LGPL v2.1 or later, while most of the code
  > is LGPL v2.0 or later, update the overall license be LGPL v2.1.
  > 
  > https://bugs.freedesktop.org/show_bug.cgi?id=57943
- the [license itself](https://gitlab.freedesktop.org/realmd/realmd/-/blob/master/COPYING) states:
  > Each version is given a distinguishing version number.  If the Library
  > specifies a version number of this License which applies to it and
  > "any later version", you have the option of following the terms and
  > conditions either of that version or of any later version published by
  > the Free Software Foundation.  If the Library does not specify a
  > license version number, you may choose any version ever published by
  > the Free Software Foundation.

  and…

  > This library is free software; you can redistribute it and/or
  > modify it under the terms of the GNU Lesser General Public
  > License as published by the Free Software Foundation; either
  > version 2.1 of the License, or (at your option) any later version.
