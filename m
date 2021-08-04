From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Wed, 04 Aug 2021 13:51:39 +0000
Message-ID: <120072.rc682636661@nixpkgs.nixlore.dev>
In-Reply-To: <120072.rc682631094@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.rc682631094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r682636661
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -0,0 +1,21 @@
> +{ callPackage, Foundation }:
> +
> +let
> +  mkGraal = opts: callPackage (import ./repository.nix opts) {
> +    inherit Foundation;
> +  };
> +in {
> +  inherit mkGraal;

Yeah, but this isn't exposed on `all-packages.nix`. So unless I misunderstood, this can't be used for this purpose.
