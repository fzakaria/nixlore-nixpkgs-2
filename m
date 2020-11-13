From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [20.09] backport of graalvm{8,11}-ce, babashka clj kondo
Date: Fri, 13 Nov 2020 18:45:03 +0000
Message-ID: <103598.rc523155470@nixpkgs.nixlore.dev>
In-Reply-To: <103598.patch.74b5b0a382cd@nixpkgs.nixlore.dev>
References: <103598@nixpkgs.nixlore.dev> <103598.patch.74b5b0a382cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103598#discussion_r523155470
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition.nix b/pkgs/development/compilers/graalvm/community-edition.nix
> @@ -0,0 +1,167 @@
> [...]
> +                         system "ln -s $2 $ENV{out}/$1";
> +                       }' $out/META-INF/symlinks
> +             perl -ne 'if (/^(.+) = ([r-])([w-])([x-])([r-])([w-])([x-])([r-])([w-])([x-])$/) {
> +                         my $mode = ($2 eq 'r' ? 0400 : 0) + ($3 eq 'w' ? 0200 : 0) + ($4  eq 'x' ? 0100 : 0) +
> +                                    ($5 eq 'r' ? 0040 : 0) + ($6 eq 'w' ? 0020 : 0) + ($7  eq 'x' ? 0010 : 0) +
> +                                    ($8 eq 'r' ? 0004 : 0) + ($9 eq 'w' ? 0002 : 0) + ($10 eq 'x' ? 0001 : 0);
> +                         chmod $mode, "$ENV{out}/$1";
> +                       }' $out/META-INF/permissions

This seems to be a very unnecessarily complicated way of unpacking a jar :smile: Its probably best to keep it in sync with master though.
