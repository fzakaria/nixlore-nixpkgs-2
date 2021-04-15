From: "jacereda" <jacereda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysbench: avoid using flags specific to the build machine
Date: Thu, 15 Apr 2021 22:02:45 +0000
Message-ID: <119463.rc614419181@nixpkgs.nixlore.dev>
In-Reply-To: <119463.rc614242666@nixpkgs.nixlore.dev>
References: <119463@nixpkgs.nixlore.dev> <119463.rc614242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119463#discussion_r614419181
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1sanvl2a52ff4shj62nw395zzgdgywplqvwip74ky8q7s6qjf5qy";
>    };
>  
> +  configureFlags = [ "--with-gcc-arch=unknown" ];

That expands to `x86_64unknown-linux-gnu`. The configure script tries to pass that to gcc via `-march`/`-mcpu`/`-m` and in all those cases it won't work, so the end result is it won't pass any of those flags and behave the same as `--without-gcc-arch`. 

I guess something like `stdenv.targetPlatform.platform.gcc.arch` would be more appropriate?
