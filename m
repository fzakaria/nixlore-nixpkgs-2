From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Sun, 11 Feb 2024 05:14:46 +0000
Message-ID: <234287.rc1485467677@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1485467677
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,278 @@
> +{ lib
> +, pkgs
> +, config
> +, ...
> +}:
> +with lib;

```suggestion
```
to address #208242 for this module, uses of `with` such as this should be avoided.
consider `inherits` where you find yourself using `lib.foo` excessively.
[this](https://nix.dev/guides/best-practices.html#with-scopes)  nix.dev page on best practices with `with` may be helpful
