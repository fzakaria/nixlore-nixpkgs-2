From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.redshift: init at 1.4.49.1000
Date: Sun, 27 Mar 2022 12:23:32 +0000
Message-ID: <156831.rc835899479@nixpkgs.nixlore.dev>
In-Reply-To: <156831.patch.6bfb28f90db9@nixpkgs.nixlore.dev>
References: <156831@nixpkgs.nixlore.dev> <156831.patch.6bfb28f90db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156831#discussion_r835899479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -174,4 +174,45 @@
> [...]
> +
> +    # `unixODBC` is loaded with `dlopen`, so `autoPatchElfHook` cannot see it, and `patchELF` phase would strip the manual patchelf. Thus:
> +    # - Manually patchelf with `unixODCB` libraries
> +    # - Disable automatic `patchELF` phase
> +    installPhase = ''
> +      mkdir -p $out/lib
> +      cp opt/amazon/redshiftodbc/lib/64/* $out/lib
> +      ${patchelf}/bin/patchelf --set-rpath ${unixODBC}/lib/ $out/lib/libamazonredshiftodbc64.so

```suggestion
      patchelf --set-rpath ${unixODBC}/lib/ $out/lib/libamazonredshiftodbc64.so
```
part of stdenv
