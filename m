From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.h3: 3.7.0 -> 3.7.1
Date: Thu, 04 Feb 2021 22:41:32 +0000
Message-ID: <111968.rc570594089@nixpkgs.nixlore.dev>
In-Reply-To: <111968.patch.5703ef1ca903@nixpkgs.nixlore.dev>
References: <111968@nixpkgs.nixlore.dev> <111968.patch.5703ef1ca903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111968#discussion_r570594089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
> @@ -1,35 +1,39 @@
> [...]
> +  nativeBuildInputs = [ scikit-build cmake cython ];
> +  propagatedBuildInputs = [ numpy ];
>  
> -  preBuild = ''
> -    substituteInPlace h3/h3.py \
> -      --subst-var-by libh3_path ${h3}/lib/libh3${stdenv.hostPlatform.extensions.sharedLibrary}
> -  '';
> +  configurePhase = "true";

```suggestion
  dontConfigure = true;
```
