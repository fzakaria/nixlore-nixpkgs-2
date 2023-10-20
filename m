From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 13:59:25 +0000
Message-ID: <254813.rc1367015546@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367015546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,208 @@
> [...]
> +, pkgs
> +, ...
> +}:
> +let
> +  inherit (lib) getExe mdDoc mkIf;
> +  inherit (lib.attrsets) attrValues filterAttrsRecursive;
> +  inherit (lib.lists) concatMap filter flatten map optional;
> +  inherit (lib.strings) concatLines;

```suggestion
  inherit (lib) getExe mdDoc mkIf attrValues filterAttrsRecursive concatMap filter flatten map optional concatLines;
```
Where does lib functions are placed in an implementation detail and they are unique across lib on purpose. We don't need to make this list even more complicated for little benefit.
