From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: init at 1.0.0
Date: Wed, 14 Sep 2022 21:12:59 +0000
Message-ID: <189729.rc971301226@nixpkgs.nixlore.dev>
In-Reply-To: <189729.patch.02646c661e46@nixpkgs.nixlore.dev>
References: <189729@nixpkgs.nixlore.dev> <189729.patch.02646c661e46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189729#discussion_r971301226
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vcmi/default.nix b/pkgs/games/vcmi/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    qtbase
> +    tbb
> +    zlib
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Version.cpp.in \
> +      --subst-var-by GIT_SHA1 "${src.rev}";

When I get past main menu and run actual scenario the program fails to load it's libraries:

```
Cannot open dynamic library (/nix/store/gnjm0qjp69bndm9dpilmc0zk8kgkcrmg-vcmi-unstable-2022-09-11//nix/store/gnjm0qjp69bndm9dpilmc0zk8kgkcrmg-vcmi-unstable-2022-09-11/lib/vcmi/AI/libVCAI.so). Throwing...
terminate called after throwing an instance of 'std::runtime_error'
  what():  Cannot open dynamic library
```

Locally I have been working it around with

```
  cmakeFlags = [
    # Make libvcmi.so discoverable in non-standard location.
    # Default rpath does not contain it at all.
    "-DCMAKE_INSTALL_RPATH=${placeholder "out"}/lib/vcmi"

    "-DENABLE_PCH=OFF"

    # Upstream assumes relative value whilc nixpkgs passes absolute.
    # Both should be allowed:
    #  https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
    # Meawhile work it around by passing relative value.
    "-DCMAKE_INSTALL_LIBDIR=lib"
  ];
```
