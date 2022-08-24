From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Wed, 24 Aug 2022 17:57:25 +0000
Message-ID: <187900.rc954116011@nixpkgs.nixlore.dev>
In-Reply-To: <187900.patch.ffd99e79b3c0@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev> <187900.patch.ffd99e79b3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#discussion_r954116011
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
> @@ -0,0 +1,42 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromSourcehut
> +, pass
> +, bemenu
> +, passBackend ? pass
> +, picker ? bemenu

```suggestion
, pass
, bemenu
```

This is brittle. If a package named picker gets added this breaks. Also I don't see the reason why we would need this because the packages only get propagated to the final environment.
