From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.0.25 -> 0.0.25b
Date: Sun, 29 Aug 2021 22:09:42 +0000
Message-ID: <136105.c907883199@nixpkgs.nixlore.dev>
In-Reply-To: <136105@nixpkgs.nixlore.dev>
References: <136105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136105#issuecomment-907883199
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we build this without `nvidia-texture-tools` on aarch64? It is marked as broken on aarch64 and the upstream has already archived the project. 

https://github.com/castano/nvidia-texture-tools

Edit: Apparently not.

```
../../../source/graphics/TextureConverter.cpp:35:10: fatal error: nvtt/nvtt.h: No such file or directory
   35 | #include "nvtt/nvtt.h"
      |          ^~~~~~~~~~~~~
compilation terminated.
make[1]: *** [graphics.make:373: obj/graphics_Release/TextureConverter.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:121: graphics] Error 2
```
