From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Fri, 17 Feb 2023 23:31:22 +0000
Message-ID: <198093.rc1110445073@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1110445073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,104 @@
> [...]
> +    flex
> +    git
> +  ] ++ lib.optional useCore [ perl gsl ]
> +  ++ lib.optional stdenv.isDarwin [ xcbuild ];
>  
> -  patches = (lib.optionals (stdenv.isDarwin) [ ./neuron-carbon-disable.patch ]);
> +  buildInputs = lib.optional useIv [
> +    xorg.libX11

apparently it wants x for darwin
```
In file included from /tmp/nix-build-neuron-8.2.1.drv-0/nrn/external/iv/src/lib/IV-2_6/xbitmap2_6.cpp:37:
In file included from /tmp/nix-build-neuron-8.2.1.drv-0/nrn/external/iv/src/include/IV-X11/xbitmap.h:29:
/tmp/nix-build-neuron-8.2.1.drv-0/nrn/external/iv/src/include/IV-X11/Xlib.h:57:10: fatal error: 'X11/Xlib.h' file not found
#include <X11/Xlib.h>
         ^~~~~~~~~~~~
1 error generated.
make[2]: *** [external/iv/src/lib/CMakeFiles/interviews.dir/build.make:696: external/iv/src/lib/CMakeFiles/interviews.dir/IV-2_6/xbitmap2_6.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:305: external/iv/src/lib/CMakeFiles/interviews.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
error: builder for '/nix/store/xp0wlxg98zfw00ji2qfa23c5437nmg64-neuron-8.2.1.drv' failed with exit code 2;
```
