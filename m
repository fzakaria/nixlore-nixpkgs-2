From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Thu, 03 Aug 2023 09:02:02 +0000
Message-ID: <245677.rc1282882657@nixpkgs.nixlore.dev>
In-Reply-To: <245677.rc1279729708@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.rc1279729708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1282882657
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix b/pkgs/applications/science/electronics/linux-gpib/linux-gpib-kernel/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "linux-gpib";
> +  version = "4.3.6";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/linux-gpib/files/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${version}/${pname}-${version}.tar.gz";
> +    hash = "sha256-Gze4xrvkhEgn+J5Jhrycezjp2uhlD1v6aX0WGv4J2Jg=";
> +  };

https://github.com/NixOS/nixpkgs/blob/d85f641287e4f632e9ee3708f0af6d8a41380e36/pkgs/top-level/python-packages.nix#L4773-L4775
This is an example from python3Packages, but you can use `inherit (pkgs) linux-gpib;` in linux-kernels.nix like this.
