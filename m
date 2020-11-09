From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-github: 4.0 -> 4.0.1
Date: Mon, 09 Nov 2020 02:19:24 +0000
Message-ID: <103099.rc519519655@nixpkgs.nixlore.dev>
In-Reply-To: <103099.rc519211687@nixpkgs.nixlore.dev>
References: <103099@nixpkgs.nixlore.dev> <103099.rc519211687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103099#discussion_r519519655
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -15,11 +15,11 @@
> [...]
>    pname = "nix-prefetch-github";
> -  version = "4.0";
> +  version = "4.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-STUyMUCWAHfDA6dkpiOqSRBL3/tubedUbWa94Kp/764=";
> +    sha256 = "sha256-asfRohjOgYxMV/wprKvxUD328GVJQkAYnuAkE09kKgs=";

I don't know if it's a standard, but `sha256 = "sha256-` only appears 199 times in the whole of nixpkgs, so it seems to be a more or less de-facto standard. Perhaps this should be taken up against the nix-prefetch-github repo.

In terms of compatibility I don't know off the top of my head if any other tools will break, but other tools (like `update-nix-fetchgit`, and the version of `nix-prefetch-github` in the current nixpkgs HEAD do not output the `sha256-` prefix.
