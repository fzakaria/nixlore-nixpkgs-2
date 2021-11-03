From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Wed, 03 Nov 2021 00:03:52 +0000
Message-ID: <141056.rc741541918@nixpkgs.nixlore.dev>
In-Reply-To: <141056.rc740290624@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev> <141056.rc740290624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#discussion_r741541918
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
> @@ -0,0 +1,119 @@
> [...]
> +    export LIBXUL_DIST=$out
> +    export PYTHON="${buildPackages.python3.interpreter}"
> +    export M4=m4
> +    export AWK=awk
> +    export AC_MACRODIR=$PWD/build/autoconf/
> +
> +    pushd js/src
> +    sh ../../build/autoconf/autoconf.sh --localdir=$PWD configure.in > configure

Looking at patchShebangs, I think it would take the first sh on the $path and it is also relying on this normally being bash's sh from the stdenv in a mkDerivation.

If that looks correct and no one thinks patchShebangs is going to be changed this seems like bug for bug compatible emulation and I'd leave it as is. I think fixing the script up to then call patchShebangs on it is the other alternative that guarantees normal even if normal changes.
