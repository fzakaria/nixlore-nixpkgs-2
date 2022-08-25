From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 18:33:34 +0000
Message-ID: <188280.rc955295556@nixpkgs.nixlore.dev>
In-Reply-To: <188280.patch.4c9c4cf95ae1@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.patch.4c9c4cf95ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r955295556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
> @@ -1,26 +1,55 @@
> [...]
> +    rev = "a1d4fca2e7c3ae3cca69593baade1ebc297a12ff";
> +    hash = "sha256-4xW4Qgr7IR055B74M/zn9cdnTmC4Pg7QZB3mH4YjDk4=";
>    };
>  
> +  patches = [
> +    (
> +      fetchpatch {
> +        url = "https://github.com/cilium/openapi/pull/1/commits/184a41c90129397c07b1f69bd1a51ea3b94422d3.patch";

Isn't that patch missing a try catch?
