From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Sat, 24 Jul 2021 17:22:09 +0000
Message-ID: <131271.rc676024055@nixpkgs.nixlore.dev>
In-Reply-To: <131271.patch.825e035a6c6e@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.patch.825e035a6c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r676024055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2770,6 +2770,9 @@ in {
>  
>    future = callPackage ../development/python-modules/future { };
>  
> +  # Defined only for Python 2 in ./python2-packages.nix
> +  futures = null;

I don't think this is a good idea. We should at least use a throw.
