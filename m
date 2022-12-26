From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_net: 2.0.1 -> 2.2.0
Date: Mon, 26 Dec 2022 01:36:42 +0000
Message-ID: <207572.c1364793890@nixpkgs.nixlore.dev>
In-Reply-To: <207572@nixpkgs.nixlore.dev>
References: <207572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207572#issuecomment-1364793890
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue here is that `SDL2_net` is looking for `libSDL2_test.a` in the `SDL2` package. By default, the `SDL2` package only has `libSDL2_test.la` because the `dontDisableStatic` is set to false, and it is never built. My first iteration overrides SDL2 to change this flag, but this means any package using `SDL2_net` and `SDL2` will have two different `SDL2`s.

Previously, SDL2_net checked for this, and disabled the tests.
```
checking for SDL... yes
checking for GUI_Create in -lGUI... no
configure: WARNING: *** Can't find the GUI library - not building test programs
The GUI library can be found at:
http://www.libsdl.org/projects/GUIlib/
```

2.2.0 doesn't have this check, and presumably enables the tests.
```
checking for sdl2 >= 2.0.4... yes
```

[Relevant github issue here](https://github.com/libsdl-org/SDL_net/issues/71)
