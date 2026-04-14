From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 14 Apr 2026 14:41:37 +0000
Message-ID: <181866.rc3080288051@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.9acdf312fe08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3080288051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xu/xu4/package.nix b/pkgs/by-name/xu/xu4/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    # need to report this upstream
> +    sed --in-place 's/-Wall/-Wall -Wno-error=format-security/g' src/Makefile
> +
> +    # disable git submodule init as part of build
> +    sed --in-place 's/^\s*git submodule.*//g' src/Makefile.common
> +
> +    # set binary version (ref https://github.com/NixOS/nixpkgs/commit/571e02812f5da12fd851557ebbacea72fc7b5121#r129407907 )
> +    sed --in-place 's/DR-1.0/${version}/' src/Makefile.common

```suggestion
    substituteInPlace src/Makefile.common \
    	--replace-fail "DR-1.0" "${version}"
```
