From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Wed, 10 Mar 2021 19:21:26 +0000
Message-ID: <115768.rc591803685@nixpkgs.nixlore.dev>
In-Reply-To: <115768.patch.e3c1c3b35b4c@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev> <115768.patch.e3c1c3b35b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#discussion_r591803685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -35,6 +45,10 @@ stdenv.mkDerivation {
>      mkdir -p $out
>      cp -a include $out/include
>      cp -a lib64 $out/lib64
> +  '' + lib.optionalString removeStatic ''
> +    rm -f $out/lib64/*.a

```suggestion
    rm $out/lib64/*.a
```
