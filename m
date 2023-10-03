From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Tue, 03 Oct 2023 15:39:35 +0000
Message-ID: <250633.rc1344320881@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1344320881
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/horizon-eda/default.nix b/pkgs/development/python-modules/horizon-eda/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, pkgs
> +, pycairo
> +, python
> +, pythonOlder
> +}:
> +
> +let
> +  base = callPackage ../../../applications/science/electronics/horizon-eda/base.nix { };

This seems like a massive reach-around, and will conflict with RFC 140. Consider yielding a reference to the file via `passthru` in `horizon-eda`
```suggestion
  base = callPackage horizon-eda.passthru.base { };
```
