From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idutils: fix by using latest gnulib
Date: Tue, 13 Jul 2021 16:10:27 +0000
Message-ID: <129904.rc668912102@nixpkgs.nixlore.dev>
In-Reply-To: <129904.rc667533458@nixpkgs.nixlore.dev>
References: <129904@nixpkgs.nixlore.dev> <129904.rc667533458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129904#discussion_r668912102
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/idutils/default.nix b/pkgs/tools/misc/idutils/default.nix
> @@ -1,27 +1,31 @@
> [...]
>      ''
> -       # Fix for building on Glibc 2.16.  Won't be needed once the
> -       # gnulib in idutils is updated.
> -       sed -i '/gets is a security hole/d' lib/stdio.in.h
> +    # replace embedded gnulib tests with those from gnulib package
> +    shopt -s extglob
> +    (cd gnulib-tests; rm -r !(Makefile.am))
> +    shopt -u extglob

I agree this would be better, but I can't get it to work.  extglob disables subsequent shell history !(..) expansion, but history expansion takes place very early: before shopt can enable extglob. Thus extglob must be enabled in a previous command or outer context. This would work:
   bash -O extglob -c "cd gnulib-tests; rm -r !(Makefile.am)"
