From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 20:10:15 +0000
Message-ID: <123053.rc633133376@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633121387@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633121387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633133376
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -9,31 +19,52 @@ stdenv.mkDerivation rec {
> [...]
> +    "MAN5PATH=/share/man/man5"
> +    "MAN8PATH=/share/man/man8"
> +    "SYSDPATH=/lib/systemd/system"
> +    "PMPATHD=/lib/systemd/system-sleep"
>    ];
>  
> +  patches = [
> +    ./atop-pm.sh.patch

I have shuffled around the patches into fix-paths.patch for atop and netatop each (replacing FHS references with @@ templates), and commented the rest
