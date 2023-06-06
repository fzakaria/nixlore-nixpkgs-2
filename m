From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lagrange: 1.16.2 -> 1.16.3"
Date: Tue, 06 Jun 2023 17:36:41 +0000
Message-ID: <236316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236316
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#236217

https://github.com/NixOS/nixpkgs/pull/236217#issuecomment-1579096049

This breaks lagrange-tui, I tried fixing it, but kept running into this error:

```console
       > /build/lagrange/src/ui/util.c: In function 'coord_MouseWheelEvent':
       > /build/lagrange/src/ui/util.c:108:9: error: implicit declaration of function 'SDL_GetGlobalMouseState'; did you mean 'SDL_GetMouseState'? [8;;https://gcc.gnu.org/onl
inedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
       >   108 |         SDL_GetGlobalMouseState(&mousePos.x, &mousePos.y);
       >       |         ^~~~~~~~~~~~~~~~~~~~~~~
       >       |         SDL_GetMouseState
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236316
base-commit: 90326adef488d63ea705ed899007a41c1d32921f
