From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] z3: Add output for Java bindings (*.jar and *.so)
Date: Sat, 09 Jan 2021 22:08:26 +0000
Message-ID: <102086.rc554478772@nixpkgs.nixlore.dev>
In-Reply-To: <102086.r564813914@nixpkgs.nixlore.dev>
References: <102086@nixpkgs.nixlore.dev> <102086.r564813914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102086#discussion_r554478772
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/z3/default.nix b/pkgs/applications/science/logic/z3/default.nix
> @@ -49,9 +49,14 @@ stdenv.mkDerivation rec {
>      mkdir -p $python/lib
>      mv $lib/lib/python* $python/lib/
>      ln -sf $lib/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary} $python/${python.sitePackages}/z3/lib/libz3${stdenv.hostPlatform.extensions.sharedLibrary}
> +  '' + optionalString javaBindings ''
> +    mkdir -p $java
> +    mv com.microsoft.z3.jar $java
> +    mv $lib/lib/libz3java.${stdenv.hostPlatform.extensions.sharedLibrary} $java

This is the preferred way to move files to another output:

```suggestion
    moveToOutput com.microsoft.z3.jar $java
    moveToOutput lib/libz3java.${stdenv.hostPlatform.extensions.sharedLibrary} $java
```

Are you sure the JAR file should end up in the root of the output?
