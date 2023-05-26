From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Fri, 26 May 2023 20:13:46 +0000
Message-ID: <233836.rc1207295574@nixpkgs.nixlore.dev>
In-Reply-To: <233836.patch.9aa6989b6454@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev> <233836.patch.9aa6989b6454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#discussion_r1207295574
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -1,9 +1,7 @@
> [...]
> -# docSupport is a big dependency, disabled by default
> -, docSupport ? false, texLive ? null, texinfo ? null, texi2html ? null
> -}:
> -
> -assert docSupport -> texLive != null && texinfo != null && texi2html != null;
> +{ lib, stdenv, fetchFromGitHub, cmake, bison, flex, libusb-compat-0_1, libelf
> +, libftdi1, readline
> +# for documentation

Probably add an `enableDocs ? !stdenv.isDarwin` here?
