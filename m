From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pluggy: 1.0.0 -> 1.2.0
Date: Tue, 18 Jul 2023 06:44:48 +0000
Message-ID: <244115.rc1266306670@nixpkgs.nixlore.dev>
In-Reply-To: <244115.patch.7f0ceb84429a@nixpkgs.nixlore.dev>
References: <244115@nixpkgs.nixlore.dev> <244115.patch.7f0ceb84429a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244115#discussion_r1266306670
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
> @@ -1,31 +1,40 @@
> [...]
> +, fetchFromGitHub
>  , setuptools-scm
>  , pythonOlder
>  , importlib-metadata
> +, callPackage
>  }:
>  
>  buildPythonPackage rec {

Maybe we could switch to finalAttrs here ?

Here are a couple links copy-pasted from a previous review from @drupol  :

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
