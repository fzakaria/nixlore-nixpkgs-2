From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Sat, 20 Nov 2021 04:44:54 +0000
Message-ID: <146564.rc753633562@nixpkgs.nixlore.dev>
In-Reply-To: <146564.rc752847120@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev> <146564.rc752847120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#discussion_r753633562
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -56,7 +56,9 @@ let
>    # See build-setupcfg/default.nix for documentation.
>    buildSetupcfg = import ../build-support/build-setupcfg self;
>  
> -  fetchPypi = callPackage ../development/interpreters/python/fetchpypi.nix { };
> +  # fetchPypi -> fetchFromPyPI
> +  fetchPypi = fetchFromPyPI;

> Is this useful? The compiler will catch it anyway...

I am all about this alias. Same as `fetchFromGithub`.
