From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: fix cross-compilation
Date: Thu, 08 Oct 2020 01:41:42 +0000
Message-ID: <99583.rc501401717@nixpkgs.nixlore.dev>
In-Reply-To: <99583.rc499987392@nixpkgs.nixlore.dev>
References: <99583@nixpkgs.nixlore.dev> <99583.rc499987392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99583#discussion_r501401717
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -18,8 +18,12 @@ stdenv.mkDerivation rec {
> [...]
>     ++ stdenv.lib.optional sensord rrdtool;
>  
> -  makeFlags = [ "PREFIX=${placeholder "out"}" "ETCDIR=${placeholder "out"}/etc" ]
> -    ++ stdenv.lib.optional sensord "PROG_EXTRA=sensord";
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "ETCDIR=${placeholder "out"}/etc"
> +    "CC=${stdenv.cc.targetPrefix}gcc"

Fixed.
