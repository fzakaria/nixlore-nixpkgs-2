From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Wed, 23 Mar 2022 03:21:32 +0000
Message-ID: <165226.rc832811859@nixpkgs.nixlore.dev>
In-Reply-To: <165226.patch.66e625348e85@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev> <165226.patch.66e625348e85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#discussion_r832811859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skein/skeinjar.nix b/pkgs/development/python-modules/skein/skeinjar.nix
> @@ -1,21 +1,19 @@
> [...]
> -  '';
> +  dontUnpack = true;
> +  dontBuild = true;
>  
>    installPhase = ''
> -    # Making sure skein.jar exists skips the maven build in setup.py
> -    mv java/target/skein-*.jar $out
> +    ${unzip}/bin/unzip ${src}

```suggestion
    unzip ${src}
```
Please add unzip to nativeBuildInputs.
