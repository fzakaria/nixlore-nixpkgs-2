From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parallels: update support for Parallels Tools
Date: Sat, 08 Jan 2022 16:57:20 +0000
Message-ID: <153665.rc780685831@nixpkgs.nixlore.dev>
In-Reply-To: <153665.rc780645366@nixpkgs.nixlore.dev>
References: <153665@nixpkgs.nixlore.dev> <153665.rc780645366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153665#discussion_r780685831
X-GitHub-Login: abbradar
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

I see, so am I correct that we don't need to create these symlinks at all nowadays, even on amd64? We already use kernel 5.10.
