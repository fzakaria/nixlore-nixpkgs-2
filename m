From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 14:57:02 +0000
Message-ID: <146564.rc753264298@nixpkgs.nixlore.dev>
In-Reply-To: <146564.rc753239239@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev> <146564.rc753239239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#discussion_r753264298
X-GitHub-Login: AndersonTorres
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

> Using the new fetcher will probably break nix-update, nixpkgs-update and nix-prefetch-url.

How?
This is not a "new fetcher", it is the same with a new name. Do the updaters rely on the name of the function?


> This is pretty clear from the line below, no need to comment it.

Okay!
