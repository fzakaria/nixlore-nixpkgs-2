From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.bin.core{,-big}: fix cross compilation
Date: Thu, 06 Apr 2023 19:41:28 +0000
Message-ID: <223303.rc1160184083@nixpkgs.nixlore.dev>
In-Reply-To: <223303.rc1159818921@nixpkgs.nixlore.dev>
References: <223303@nixpkgs.nixlore.dev> <223303.rc1159818921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223303#discussion_r1160184083
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -38,7 +38,13 @@ let
>        # http://mirrors.ctan.org/systems/doc/kpathsea/kpathsea.pdf for more
>        # details
>        sed -i '/^#define ST_NLINK_TRICK/d' texk/kpathsea/config.h
> -    '';
> +    '' +
> +    # when cross compiling, we must use himktables from PATH
> +    # (i.e. from buildPackages.texlive.bin.core.dev)
> +    lib.optionalString (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform))  ''

I think so.  I can never remember the precedence rules for `!` and `&&`.  I guess it's like my own personal version of dyslexia.  I confess that it is at least part of why I opened https://github.com/NixOS/nixpkgs/pull/220435
