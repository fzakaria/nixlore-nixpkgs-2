From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Tue, 03 Oct 2023 15:44:54 +0000
Message-ID: <250633.rc1344328321@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1344328321
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/horizon-eda/default.nix b/pkgs/development/python-modules/horizon-eda/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make -j$NIX_BUILD_CORES pymodule
> +
> +    runHook postBuild
> +  '';

I'm not sure what the `"other"` buildPhase does by default, but `stdenv` defaults to using `make`. Try this:

```suggestion
  makeFlagsArray = [ "pymodule" ];
```
