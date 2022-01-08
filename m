From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 16:50:40 +0000
Message-ID: <153665.rc780685323@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc780645366@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc780645366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780685323
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -57,109 +64,63 @@ stdenv.mkDerivation rec {
> [...]
> -
> -      cd lib
> -      libGLname=$(echo libGL.so*)
> -      ln -s $libGLname libGL.so
> -      ln -s $libGLname libGL.so.1
> +      cd $out/lib
> +      ln -s libPrlWl.so.1.0.0 libPrlWl.so.1
> +      ${if aarch64 then "" else "

OpenGL support is provided by [VirGL](https://kb.parallels.com/en/128518) starting from Parallels Desktop 17, so that it already works without Parallels Tools.
