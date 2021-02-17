From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] raspberrypi: update kernel, firmware, eeprom and userland
Date: Wed, 17 Feb 2021 19:37:39 +0000
Message-ID: <113363.c780801387@nixpkgs.nixlore.dev>
In-Reply-To: <113363@nixpkgs.nixlore.dev>
References: <113363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113363#issuecomment-780801387
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel currently fails to build: 

```
  CC [M]  drivers/gpu/drm/ast/ast_mode.o
../drivers/gpu/drm/ast/ast_mode.c:851:18: error: initialization of 'void (*)(struct drm_crtc *, struct drm_atomic_state *)' from incompatible pointer type 'void (*)(struct drm_crtc *, struct drm_crtc_state *)' [-Werror=incompatible-pointer-types]
  851 |  .atomic_flush = ast_crtc_helper_atomic_flush,
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
../drivers/gpu/drm/ast/ast_mode.c:851:18: note: (near initialization for 'ast_crtc_helper_funcs.atomic_flush')
  CC [M]  net/x25/x25_route.o
cc1: some warnings being treated as errors
make[5]: *** [../scripts/Makefile.build:279: drivers/gpu/drm/ast/ast_mode.o] Error 1
make[4]: *** [../scripts/Makefile.build:496: drivers/gpu/drm/ast] Error 2
make[3]: *** [../scripts/Makefile.build:496: drivers/gpu/drm] Error 2
make[2]: *** [../scripts/Makefile.build:496: drivers/gpu] Error 2
make[1]: *** [/build/source/Makefile:1808: drivers] Error 2
make[1]: *** Waiting for unfinished jobs....
```

I'm disabling DRM_AST now and retrying.
