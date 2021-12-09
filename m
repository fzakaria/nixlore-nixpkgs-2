From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove unused bindings
Date: Thu, 09 Dec 2021 18:43:18 +0000
Message-ID: <149892.rc766060134@nixpkgs.nixlore.dev>
In-Reply-To: <149892.r828059891@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev> <149892.r828059891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892#discussion_r766060134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/fetchpypi.nix b/pkgs/development/interpreters/python/fetchpypi.nix
> @@ -20,7 +20,7 @@ let
>  
>    in compute (builtins.removeAttrs attrs ["format"]);
>  
> -in makeOverridable( {format ? "setuptools", sha256 ? "", hash ? "", ... } @attrs:

This might be a false positive `builtins.functionArgs`, which `makeOverridable` uses will return a different result.
