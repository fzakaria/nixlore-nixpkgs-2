From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsftpd: fix build with gcc9
Date: Wed, 12 May 2021 19:15:15 +0000
Message-ID: <122709.rc631332340@nixpkgs.nixlore.dev>
In-Reply-To: <122709.rc631323151@nixpkgs.nixlore.dev>
References: <122709@nixpkgs.nixlore.dev> <122709.rc631323151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122709#discussion_r631332340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ftp/vsftpd/default.nix b/pkgs/servers/ftp/vsftpd/default.nix
> @@ -24,7 +24,11 @@ stdenv.mkDerivation rec {
>    '';
>  
>    NIX_LDFLAGS = "-lcrypt -lssl -lcrypto -lpam -lcap";
> -  NIX_CFLAGS_COMPILE = "-Wno-error=enum-conversion";
> +
> +  # On gcc9, this would produce
> +  #   error: '-Werror=enum-conversion': no option -Wenum-conversion
> +  NIX_CFLAGS_COMPILE = lib.optionalString (lib.versionAtLeast stdenv.cc.version "10")

I tested compiling with clang and then it complains about gcc not being found so I did not bother with that.
