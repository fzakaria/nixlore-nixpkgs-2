From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Mon, 31 Jul 2023 00:21:18 +0000
Message-ID: <245677.rc1278644651@nixpkgs.nixlore.dev>
In-Reply-To: <245677.rc1277442644@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.rc1277442644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1278644651
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/linux-gpib-user/default.nix b/pkgs/applications/science/electronics/linux-gpib/linux-gpib-user/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    url = "https://sourceforge.net/projects/linux-gpib/files/linux-gpib%20for%203.x.x%20and%202.6.x%20kernels/${version}/linux-gpib-${version}.tar.gz";
> +    hash = "sha256-Gze4xrvkhEgn+J5Jhrycezjp2uhlD1v6aX0WGv4J2Jg=";
> +  };
> +
> +  unpackPhase = ''
> +    tar xf $src
> +    tar xf linux-gpib-${version}/${pname}-${version}.tar.gz
> +  '';

Yes. The main tarball consists of two nested tarballs, containing the package for the `linux-gpib-kernel` and `linux-gpib-user`.
