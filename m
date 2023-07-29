From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.insightface: init at 0.7.3
Date: Sat, 29 Jul 2023 11:39:41 +0000
Message-ID: <244655.rc1278288301@nixpkgs.nixlore.dev>
In-Reply-To: <244655.patch.2e83201310d5@nixpkgs.nixlore.dev>
References: <244655@nixpkgs.nixlore.dev> <244655.patch.2e83201310d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244655#discussion_r1278288301
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
> @@ -17,9 +17,17 @@ buildPythonPackage {
>  
>    LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.mxnet ];
>  
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    # Needed with GCC 12
> +    "-Wno-error=maybe-uninitialized"
> +  ];
> +

This can be removed.
