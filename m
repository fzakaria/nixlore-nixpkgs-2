From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 10 Jan 2023 18:03:29 +0000
Message-ID: <209941.c1377649809@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-1377649809
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I investigated a bit further: Mlt creates its own library installed in `$out/lib/mlt-7/libmltglaxnimate.so`. The source (a single file + some yaml) of this library requires a few things from glaxnimate notably `src/core/application_info_generated.in.hpp` (just containing `#define …` for the version of the project, the description…) and `io/io_registry.hpp` (see [here](https://github.com/mltframework/mlt/blob/350fb53d082b6526478961c91cb7fe1e526d98fb/src/modules/glaxnimate/producer_glaxnimate.cpp#L27), the cmake rule being [here](https://github.com/mltframework/mlt/blob/350fb53d082b6526478961c91cb7fe1e526d98fb/src/modules/glaxnimate/CMakeLists.txt#L155-L158)). The problem is that glaxnimate is not exporting any libraries, so instead of copy/pasting code from glaxnimate, MLT just uses some code using git submodule. To compile these files, a CMake file has been written [here](https://github.com/mltframework/mlt/blob/350fb53d082b6526478961c91cb7fe1e526d98fb/src/modules/glaxnimate/CMakeLists.txt). While it's surprisingly long, as far as I understand it just [adds glaxnimate's code in the include directory](https://github.com/mltframework/mlt/blob/350fb53d082b6526478961c91cb7fe1e526d98fb/src/modules/glaxnimate/CMakeLists.txt#L151-L152), [add the source](https://github.com/mltframework/mlt/blob/350fb53d082b6526478961c91cb7fe1e526d98fb/src/modules/glaxnimate/CMakeLists.txt#L157), and installs the library.

Note that as I understand, because all `.cpp` files of glaxnimate are [included in the source of the library](https://github.com/mltframework/mlt/blob/350fb53d082b6526478961c91cb7fe1e526d98fb/src/modules/glaxnimate/CMakeLists.txt#L157), there is no need anymore to link any potential (non-existing) glaxnimate library since it's packed into MLT, which is confirmed by a quick look at the final library:
```
$ ldd libmltglaxnimate.so | rg glax
```

So to fix it properly, we would need to patch glaxnimate to install the libraries, and patch MLT to use glaxnimate instead of a submodule… This might be doable, but quite a lot of work compared to simply adding the submodule as I do right now… Note that I filled a bug [here](https://gitlab.com/mattbas/glaxnimate/-/issues/545) to ask glaxnimate to install the library files (they might not want in case their library is not stable enough). If the library is not stable, then I guess it's a good idea to **keep the submodule** as upgrading glaxnimate might change the version used by MLT and break other stuff.

@SuperSandro2000 thanks, I'll follow them better (I didn't know that case was important and used by bots), but since my commit touches two packages, how should I write that? Do I need to write one commit per program?
