From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Thu, 03 Jun 2021 07:48:48 +0000
Message-ID: <125184.rc644566247@nixpkgs.nixlore.dev>
In-Reply-To: <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.patch.9e6417f2a4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r644566247
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/apple_sdk.nix
> @@ -119,6 +119,20 @@ in rec {
> [...]
> +
> +      dontUnpack = true;
> +      dontBuild = true;
> +
> +      installPhase = ''
> +        mkdir -p $out/include $out/lib
> +        ln -s "${lib.getDev MacOSX-SDK}/include/sandbox.h" $out/include/sandbox.h
> +        cp "${darwin-stubs}/usr/lib/libsandbox.1.tbd" $out/lib

The current situation is: darwin-stubs are generated from 10.12, and MacOSX-SDK provides stubs for 11.

```suggestion
        ln -s "${MacOSX-SDK}/usr/include/sandbox.h" $out/include/sandbox.h
        cp "${MacOSX-SDK}/usr/lib/libsandbox.1.tbd" $out/lib
```
