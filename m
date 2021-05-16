From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:53:46 +0000
Message-ID: <123053.rc633157474@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151534@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633157474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -9,31 +19,55 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -e "/touch.*LOGPATH/s@touch@echo should have created @" -i Makefile
> +    for f in *.{sh,service}; do
> +      findutils=${findutils} systemd=${systemd} substituteAllInPlace "$f"
> +    done
> +
>      sed -e 's/chown/true/g' -i Makefile
> -    sed -e '/chkconfig/d' -i Makefile
>      sed -e 's/chmod 04711/chmod 0711/g' -i Makefile

substituteInPlace should be used for simple replaces instead of patches to keep the repository small.
