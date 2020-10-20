From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf: 1.13.10 -> 2.0.42
Date: Tue, 20 Oct 2020 04:50:50 +0000
Message-ID: <101113.rc508207512@nixpkgs.nixlore.dev>
In-Reply-To: <101113.patch.092f2a84d1a0@nixpkgs.nixlore.dev>
References: <101113@nixpkgs.nixlore.dev> <101113.patch.092f2a84d1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101113#discussion_r508207512
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/default.nix b/pkgs/applications/misc/polar-bookshelf/default.nix
> @@ -10,12 +10,12 @@
> [...]
> +  version = "2.0.42";
>  
>    # fetching a .deb because there's no easy way to package this Electron app
>    src = fetchurl {
> -    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
> -    sha256 = "1bxcyf6n2m5x1z8ic6kzskinyyc6lh6nj0bycbwc524n6ms5j99p";
> +    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-desktop-app-${version}-amd64.deb";
> +    sha256 = "sha256-JyO71wyE6b0iHAYs/6/WbG+OdUVUUPpJla+ZUzg0Gng=";

Maybe better expressed in terms of [nix-hash output](https://nixos.org/manual/nix/stable/#name-8)?

Though I suppose if still going for the SRI route, use the `hash` attr instead:

```suggestion
    hash = "sha256-JyO71wyE6b0iHAYs/6/WbG+OdUVUUPpJla+ZUzg0Gng=";
```
