From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Sat, 18 Mar 2023 20:18:44 +0000
Message-ID: <221109.rc1141147773@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1139564604@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1139564604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1141147773
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -36,12 +36,21 @@ let
> [...]
>      featureFlags.minimalModules = {};
>    };
> -  evalMinimalConfig = module: nixosLib.evalModules { modules = [ module ]; };
> +  nixosLib = import ../lib {};
> +
> +  inherit
> +    (nixosLibExperimental)
> +    evalModules;

Yep, this is an easy fix!
