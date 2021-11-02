From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_*: updates and cleanup
Date: Tue, 02 Nov 2021 09:50:56 +0000
Message-ID: <141056.rc740884666@nixpkgs.nixlore.dev>
In-Reply-To: <141056.rc740290624@nixpkgs.nixlore.dev>
References: <141056@nixpkgs.nixlore.dev> <141056.rc740290624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141056#discussion_r740884666
X-GitHub-Login: SuperSandro2000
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

sh can be either dash, ash or bash depending where you are and it would be nice to be explicit about this. For NixOS IIRC /bin/sh is different in the sandbox and outside the sandbox.
