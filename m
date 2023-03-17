From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 02:02:13 +0000
Message-ID: <221109.rc1139564604@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.39ac51bf0f2e@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.39ac51bf0f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139564604
X-GitHub-Login: roberth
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

An `evalModules` variable without a parent attrset to disambiguate it is not so great. It's not `lib.evalModules` after all, and that we be all too easy for the reader to assume.
