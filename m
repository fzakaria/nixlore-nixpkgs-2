From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build without python
Date: Sun, 11 Apr 2021 07:26:59 +0000
Message-ID: <119090.rc611144805@nixpkgs.nixlore.dev>
In-Reply-To: <119090.rc611138987@nixpkgs.nixlore.dev>
References: <119090@nixpkgs.nixlore.dev> <119090.rc611138987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119090#discussion_r611144805
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
> @@ -35,15 +35,16 @@ stdenv.mkDerivation rec {
> [...]
> -    "PYTHON=${python3.pythonForBuild}/bin/python"
> -    "PYTHONLIBDIR=$(py)/${python3.sitePackages}"
>      "SBINDIR=$(bin)/sbin"
>      "SHLIBDIR=$(out)/lib"
>  
>      "LIBSEPOLA=${lib.getLib libsepol}/lib/libsepol.a"
> +  ] ++ optionals enablePython [
> +    "PYTHON=${python3.pythonForBuild}/bin/python"

Done, thanks
