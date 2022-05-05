From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 22:57:56 +0000
Message-ID: <147486.rc866371956@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866371956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -52,56 +28,61 @@ let
> [...]
> +      fetchurl {
> +        url = "https://www.mrc-lmb.cam.ac.uk/${mosflmName}/${mosflmName}/ver${
> +            builtins.replaceStrings [ "." ] [ "" ] mosflmVersion
> +          }/pre-built/${mosflmName}-linux-64-noX11.zip";
> +        sha256 = "1rqh3nprxfmnyihllw31nb8i3wfhybmsic6y7z6wn4rafyv3w4fk";
> +      };
> +    mosflmBinary =
> +      if stdenv.isDarwin then "bin/mosflm" else "mosflm-linux-64-noX11";

```suggestion
    mosflmBinary = if stdenv.isDarwin then "bin/mosflm" else "mosflm-linux-64-noX11";
```
