From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geos: 3.10.2 -> 3.11.0
Date: Mon, 18 Jul 2022 21:34:28 +0000
Message-ID: <181988.rc923879572@nixpkgs.nixlore.dev>
In-Reply-To: <181988.rc923877888@nixpkgs.nixlore.dev>
References: <181988@nixpkgs.nixlore.dev> <181988.rc923877888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181988#discussion_r923879572
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygeos/default.nix b/pkgs/development/python-modules/pygeos/default.nix
> @@ -17,6 +17,12 @@ buildPythonPackage rec {
>      sha256 = "sha256-PEFULvZ8ZgFfRDrj5uaDUDqKIh+cJPsjgPauQq7RYAo=";
>    };
>  
> +  patches = [
> +    # Adapt https://github.com/shapely/shapely/commit/4889bd2d72ff500e51ba70d5b954241878349562,
> +    # backporting to pygeos
> +    ./fix-for-geos-3-11.patch

The catch for pygeos is that it also requires a `sed`/`substituteInPlace` of all `shapely` references back to `pygeos`, but I should be able to apply this logic to shapely itself.
