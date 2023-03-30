From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: enable debuginfod support
Date: Thu, 30 Mar 2023 20:35:38 +0000
Message-ID: <223240.rc1153761044@nixpkgs.nixlore.dev>
In-Reply-To: <223240.rc1152355707@nixpkgs.nixlore.dev>
References: <223240@nixpkgs.nixlore.dev> <223240.rc1152355707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223240#discussion_r1153761044
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -77,15 +77,43 @@ stdenv.mkDerivation rec {
> [...]
> +      mv -v $i $libdebuginfod/lib/
> +    done
> +
> +    # fix the executables depending on it
> +    for i in $bin/bin/debuginfod*; do
> +      origRpath="$(patchelf --print-rpath "$i")"
> +      patchelf --set-rpath "$libdebuginfod/lib:$origRpath" "$i"
> +    done

> WDYT of just installing debuginfod by default?

tbh I expected that people would oppose that, given that elfutils is in the closure of approximately everything through systemd (udev), hence the extra work I did here. If you don't mind I'll wait for a second opinion before going in this direction.

> The need for patchelf to keep the package running always irks me: it always has a potential missing some reference to patch.

there are install tests, and they catch the regression if one remove the patchelf invocation, so that seems unlikely.



To give actual numbers: elfutils.bin grows from 47MB to 73MB in closure size by enabling debuginfod support, and the exact list of added dependencies is sqlite, curl, libmicrohttpd, libarchive. It is true that systemd depends on curl and libmicrohttpd, and that nix depends the remaining two, so we will likely have them in most nixos closures.
