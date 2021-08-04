From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmce: 21.0.0 -> 21.2.0
Date: Wed, 04 Aug 2021 13:22:57 +0000
Message-ID: <120072.rc682610863@nixpkgs.nixlore.dev>
In-Reply-To: <120072.patch.5cdbd94cf945@nixpkgs.nixlore.dev>
References: <120072@nixpkgs.nixlore.dev> <120072.patch.5cdbd94cf945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120072#discussion_r682610863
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
> +    Foundation = Foundation;
> +  };
> +in {
> +  mkGraal = mkGraal;

```suggestion
  inherit mkGraal;
```
