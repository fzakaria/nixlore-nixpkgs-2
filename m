From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] z3: Add output for Java bindings (*.jar and *.so)
Date: Sun, 10 Jan 2021 09:17:33 +0000
Message-ID: <102086.rc554536515@nixpkgs.nixlore.dev>
In-Reply-To: <102086.rc554478772@nixpkgs.nixlore.dev>
References: <102086@nixpkgs.nixlore.dev> <102086.rc554478772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102086#discussion_r554536515
X-GitHub-Login: lorenzleutgeb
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

Thanks for introducing me to `moveToOutput`.

I did some more searching, and found [`addPkgToClassPath`](https://github.com/NixOS/nixpkgs/blob/e7fe577d9803885d1191c6612b95c246cb605dde/pkgs/build-support/setup-hooks/set-java-classpath.sh#L6-L11) which suggests to use `$java/share/java/com.microsoft.z3.jar`. Also matches [this suggestion](https://static.domenkozar.com/nixpkgs-manual-sphinx-exp/language-support.xml.html#java).

I could not use `moveToOutput` for the JAR, because it is not copied to `$out` above.

Fixed in 714aab4f477.

Please reconsider.
