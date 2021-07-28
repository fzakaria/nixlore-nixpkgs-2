From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Wed, 28 Jul 2021 08:57:10 +0000
Message-ID: <131271.rc678110322@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc677438047@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc677438047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r678110322
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2772,6 +2772,8 @@ in {
>  
>    future = callPackage ../development/python-modules/future { };
>  
> +  futures = throw "futures is only available for Python 2";

You are right, I mixed up 2 and 3.

It's a pity this is needed. The idea is to get rid of all mention of Python 2 from `python-packages.nix`. Contributors should not need to think about Python 2. If we now need to start adding `throw` when a package is not available for Python 3, the whole splitting into `python-packages.nix` and `python2-packages.nix` has been for nothing.
