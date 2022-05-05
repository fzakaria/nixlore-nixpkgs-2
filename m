From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Thu, 05 May 2022 22:59:50 +0000
Message-ID: <147486.rc866372678@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r866372678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -52,56 +28,61 @@ let
> [...]
> +    mosflmBinary =
> +      if stdenv.isDarwin then "bin/mosflm" else "mosflm-linux-64-noX11";
> +  in stdenv.mkDerivation rec {
> +    pname = mosflmName;
> +    version = mosflmVersion;
> +
> +    src = mosflmSrc;
> +

```suggestion
    pname = "mosflm";
    inherit version src;
```
