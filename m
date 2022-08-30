From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Tue, 30 Aug 2022 14:28:49 +0000
Message-ID: <161278.rc958558259@nixpkgs.nixlore.dev>
In-Reply-To: <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.patch.499aebcf340f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r958558259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +, squash-block-size ? "1M"
> +}:
> +
> +let
> +  assertUnitNames = lib.assertMsg (lib.all (u: lib.hasPrefix pname u.name) units) ''
> +    Unit names must be prefixed with the service name
> +  '';
> +  filterNull = lib.filterAttrs (_: v: v != null);

```suggestion
  filterNull = lib.filterAttrs (_: v: v != null);
```
