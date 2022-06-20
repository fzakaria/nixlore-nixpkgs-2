From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: retain libSDL2main.a
Date: Mon, 20 Jun 2022 20:52:10 +0000
Message-ID: <149601.c1160838746@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601#issuecomment-1160838746
X-GitHub-Login: k3a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cpages (SDL2 maintainer) can you please shed light on this? For example openboardview [wants to link SDLmain.a directly](https://github.com/OpenBoardView/OpenBoardView/blob/8a8cb7144198c474c559044c858636c988723b27/src/openboardview/CMakeLists.txt#L217) and SDLmain.a library is also a part of SDL2 package in Arch Linux:

```
# pacman -Ql sdl2 | grep /libSDL
sdl2 /usr/lib/libSDL2-2.0.so
sdl2 /usr/lib/libSDL2-2.0.so.0
sdl2 /usr/lib/libSDL2-2.0.so.0.22.0
sdl2 /usr/lib/libSDL2.so
sdl2 /usr/lib/libSDL2main.a
```

From the web:
SDL2main provides SDL_main(), which is a global entry point for all SDL apps. You are not required/forced to use it, but is presence is based on the variety of the systems SDL supports. Windows uses WinMain(), Linux uses main(), Android needs JNI and some Java to actually use SDL, so SDL_main() makes things a little easier.

EDIT: I solved it by removing this dependency in CMakeLists.txt as the project doesn't seem to be using it on desktop Linux.
But it looks like this .a library should be present in the Nix SDL2 package for maximum compatibility anyway.
