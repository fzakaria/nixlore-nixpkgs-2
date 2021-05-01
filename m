From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ratarmount: init at 0.7.0
Date: Sat, 01 May 2021 17:35:46 +0000
Message-ID: <121412.rc624540553@nixpkgs.nixlore.dev>
In-Reply-To: <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
References: <121412@nixpkgs.nixlore.dev> <121412.patch.f3e2d9223ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121412#discussion_r624540553
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_gzip/default.nix b/pkgs/development/python-modules/indexed_gzip/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pkgs

Referencing pkgs directly is highly discouraged. It makes overriding an individual package very difficult to do as you would need to create a new top-level package set to then override a dependency. Instead, please list each dependency individiually, and if pulling from another package set (e.g. `python3Packages.docker` vs `pkgs.docker`), please alter the `callPackage` to reference the dependency e.g. `python3Packages.callPackage ./<package>.nix { inherit (pkgs) docker; };`
```suggestion
, zlib
```
