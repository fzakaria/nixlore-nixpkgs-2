From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indlib: 1.8.9 -> 1.9.0
Date: Tue, 27 Apr 2021 19:27:21 +0000
Message-ID: <120459.rc621529386@nixpkgs.nixlore.dev>
In-Reply-To: <120459.patch.14db724f1fea@nixpkgs.nixlore.dev>
References: <120459@nixpkgs.nixlore.dev> <120459.patch.14db724f1fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120459#discussion_r621529386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
> @@ -1,11 +1,29 @@
> [...]
> +    withFirmware = stdenv.isx86_64;
> +    firmware = indi-firmware;
> +  };
>  in
> -callPackage indi-with-drivers {
> -  pkgName = "indi-full";
> +callPackage ./indi-with-drivers.nix {
> +  name = "indi-full-${indi-version}";

```suggestion
  pname = "indi-full";
  version = indi-version;
```
