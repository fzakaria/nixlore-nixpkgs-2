From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkjoin: print warning when keeping existing file
Date: Sun, 05 Feb 2023 11:41:16 +0000
Message-ID: <214710.rc1096669957@nixpkgs.nixlore.dev>
In-Reply-To: <214710.patch.d1bb936cf77c@nixpkgs.nixlore.dev>
References: <214710@nixpkgs.nixlore.dev> <214710.patch.d1bb936cf77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214710#discussion_r1096669957
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -509,8 +509,8 @@ rec {
>        ''
>          mkdir -p $out
>          for i in $(cat $pathsPath); do
> -          ${lndir}/bin/lndir -silent $i $out
> -        done
> +          ${lndir}/bin/lndir $i $out
> +        done 2>&1 | sed 's/^/symlinkJoin: warning: keeping existing file: /'

This is just a clever way to say "prepend every nonempty line"? Wow!
