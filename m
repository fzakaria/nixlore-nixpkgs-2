From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libutil.a when libutil.so.1 is unavailable
Date: Mon, 25 Sep 2023 00:31:54 +0000
Message-ID: <254334.rc1335279996@nixpkgs.nixlore.dev>
In-Reply-To: <254334.rc1335180210@nixpkgs.nixlore.dev>
References: <254334@nixpkgs.nixlore.dev> <254334.rc1335180210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254334#discussion_r1335279996
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -154,6 +154,8 @@ in
>        mkdir -p $static/lib
>        mv $out/lib/*.a $static/lib
>        mv $static/lib/lib*_nonshared.a $out/lib
> +      # If libutil.so.1 is missing, libutil.a is required.
> +      test -f $out/lib/libutil.so.1 || mv $static/lib/libutil.a $out/lib

See https://github.com/bminor/glibc/blob/5d00c201b9a2da768a79ea8d5311f257871c0b43/login/Makefile#L49-L62 for the relevant part in glibc.
