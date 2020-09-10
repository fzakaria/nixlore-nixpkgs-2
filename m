From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Thu, 10 Sep 2020 12:59:11 +0000
Message-ID: <97465.rc486315327@nixpkgs.nixlore.dev>
In-Reply-To: <97465.rc486282183@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.rc486282183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r486315327
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -29,24 +41,27 @@ stdenv.mkDerivation rec {
> [...]
> -    substituteInPlace ssh_filter_btrbk.sh --replace logger ${utillinux}/bin/logger
>    '';
>  
>    preFixup = ''
>      wrapProgram $out/sbin/btrbk \
>        --set PERL5LIB $PERL5LIB \
>        --prefix PATH ':' "${stdenv.lib.makeBinPath [ btrfs-progs bash mbuffer openssh ]}"
> +    substituteInPlace $out/sbin/btrbk --replace "${buildPackages.bash}" "${bash}"

The issue is that cross-building will cause `wrapProgram` to run on the build host  and the `@shell@` placeholder with `${buildPackages.bash}` instead of `${pkgs.bash}` which is imo. a bug in `wrapProgram`
