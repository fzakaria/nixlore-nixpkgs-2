From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 16:50:48 +0000
Message-ID: <124866.rc641959654@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641944974@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641944974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641959654
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -20,12 +20,14 @@
> [...]
> -
>      in
>      {
>        lib = lib.extend (final: prev: {
> +        inherit (import ./lib/flake-utils.nix {
> +          nixpkgs = self;
> +          inherit systems;
> +        }) eachSystem eachDefaultSystem;

if we disagree, we could use both? There's a precedence for that https://ramdajs.com/docs/#forEach
