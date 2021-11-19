From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 17:14:43 +0000
Message-ID: <146564.rc753379076@nixpkgs.nixlore.dev>
In-Reply-To: <146564.rc753239239@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev> <146564.rc753239239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#discussion_r753379076
X-GitHub-Login: jonringer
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

nix-prefetch-url should be fine. AFAIK, it only works with the nix store and curl.

`nix-update` might be sensitive to that term. But it's not like we are rolling it out immediately
