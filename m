From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Fri, 19 Nov 2021 14:31:37 +0000
Message-ID: <146564.rc753240455@nixpkgs.nixlore.dev>
In-Reply-To: <146564.rc752847120@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev> <146564.rc752847120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#discussion_r753240455
X-GitHub-Login: SuperSandro2000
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

> If you emit warnings then that breaks a lot of CI's (including ofborg)

Which is kinda stupid.

I see myself already doing this quite often so why not.

```suggestion
  fetchPypi = fetchFromPyPI;
  fetchFromPyPi = throw "Did you mean fetchFromPyPI?"
```
