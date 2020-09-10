From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Thu, 10 Sep 2020 15:40:59 +0000
Message-ID: <97465.rc486444167@nixpkgs.nixlore.dev>
In-Reply-To: <97465.rc486282183@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.rc486282183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r486444167
X-GitHub-Login: asymmetric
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

I see. Yeah this is not very pretty, but I guess we can live with it.
