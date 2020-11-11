From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual/stdenv: improve cmake documentation
Date: Wed, 11 Nov 2020 23:55:16 +0000
Message-ID: <103506.rc521712192@nixpkgs.nixlore.dev>
In-Reply-To: <103506.rc521700030@nixpkgs.nixlore.dev>
References: <103506@nixpkgs.nixlore.dev> <103506.rc521700030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103506#discussion_r521712192
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
> @@ -2111,16 +2111,106 @@ postInstall = ''
> [...]
>       <listitem>
>        <para>
> -       Overrides the default configure phase to run the CMake command. By default, we use the Make generator of CMake. In addition, dependencies are added automatically to CMAKE_PREFIX_PATH so that packages are correctly detected by CMake. Some additional flags are passed in to give similar behavior to configure-based packages. You can disable this hook’s behavior by setting configurePhase to a custom value, or by setting dontUseCmakeConfigure. cmakeFlags controls flags passed only to CMake. By default, parallel building is enabled as CMake supports parallel building almost everywhere. When Ninja is also in use, CMake will detect that and use the ninja generator.
> +       Overrides the default configure phase to run the CMake command. By default, we use the Make generator of CMake, however, if ninja is present, then the ninja generator will be used instead. In addition, dependencies are added automatically to CMAKE_PREFIX_PATH so that packages are correctly detected by CMake. By default, the cmake configurePhase can be thought of as:
> +       <programlisting>
> +mkdir build
> +cd build
> +cmake ..</programlisting>

this was meant to give more of an intuition as to what the configure step was doing without any additional configuration. Also, aligns closely with upstream expectations https://cmake.org/cmake/help/v3.19/manual/cmake.1.html#generate-a-project-buildsystem

I was afraid of adding more context, otherwise I would end up with:
```
    if [ -z "${dontUseCmakeBuildDir-}" ]; then
        mkdir -p build
        cd build
        cmakeDir=${cmakeDir:-..}
    fi

  cmake ${cmakeDir:-.} $cmakeFlags "${cmakeFlagsArray[@]}"
```

this could be extended further with all of the flags that we pass by default, but each "detail" we add, makes it harder to parse
