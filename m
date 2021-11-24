From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Wed, 24 Nov 2021 13:58:59 +0000
Message-ID: <136921.rc756101758@nixpkgs.nixlore.dev>
In-Reply-To: <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r756101758
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/scope.nix b/pkgs/development/compilers/factor-lang/scope.nix
> @@ -0,0 +1,16 @@
> +{ stdenv, pkgs, lib
> +, overrides ? (self: super: {})}:
> +
> +let
> +  inside = (self:
> +  let callPackage = pkgs.newScope self;
> +  in rec {
> +    interpreter = callPackage ./factor98.nix { inherit stdenv; };

```suggestion
    interpreter = callPackage ./factor98.nix { inherit (pkgs) stdenv; };
```
