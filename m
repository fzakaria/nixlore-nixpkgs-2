From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Mon, 02 Aug 2021 07:55:12 +0000
Message-ID: <131970.rc680742014@nixpkgs.nixlore.dev>
In-Reply-To: <131970.patch.a1a34f71dc47@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.patch.a1a34f71dc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r680742014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,27 @@
> [...]
> +    repo = "fastNLO";
> +    inherit rev;
> +    hash = "sha256-FEKnEnK90tT4BJJ6MLva9lCl3aYzO1YGdx/8Ol2vM7M=";
>    };
>  
> -  nativeBuildInputs = lib.optional withPython autoreconfHook;
> +  prePatch = ''
> +    cd v2.5/toolkit

```suggestion
    cd v${lib.versions.majorMinor version}/toolkit
```
