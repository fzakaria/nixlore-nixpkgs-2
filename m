From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Wed, 04 Aug 2021 15:31:23 +0000
Message-ID: <120072.rc682727992@nixpkgs.nixlore.dev>
In-Reply-To: <120072.rc682631094@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.rc682631094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r682727992
X-GitHub-Login: ericdallo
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

@thiagokokada we expose the `graalvmCEPackages`, so it would be possible use like `graalvmCEPackages.mkGraal` right? just like the flutter one
