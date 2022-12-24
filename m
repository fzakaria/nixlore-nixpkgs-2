From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib pkg, added support for aarm64, added snick as maintainer
Date: Sat, 24 Dec 2022 01:22:04 +0000
Message-ID: <202581.rc1056710005@nixpkgs.nixlore.dev>
In-Reply-To: <202581.rc1046186004@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev> <202581.rc1046186004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581#discussion_r1056710005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -51,6 +69,11 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  preFixup = ''
> +    # fix missing libudev
> +    ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.1
> +  '';

patchelf is a tool to manipulate .so files. You probably want something like https://github.com/NixOS/nixpkgs/blob/c48a958765d67d6f7e74ad8ab194440c3e8d1d08/pkgs/applications/editors/emacs/generic.nix#L239
