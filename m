From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose SDL2 as sdl2 in pkgconfig to maintian consistency with other distros
Date: Wed, 13 Oct 2021 16:52:57 +0000
Message-ID: <141523.c942500104@nixpkgs.nixlore.dev>
In-Reply-To: <141523@nixpkgs.nixlore.dev>
References: <141523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141523#issuecomment-942500104
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the library used `sdl2` because it is how every other distro exposes the library, and I don't see a reason why Nix needs to change this.

Looking at https://archlinux.org/packages/extra/x86_64/sdl2/ and the "Package Contents" section, it seems like Arch Linux also uses `SDL2` in uppercase. Installing `pkgconf` made it so the library name is case insensitive, however. (Meaning I could do something like `SdL2`)

And judging from the Windows MinGW development library on https://libsdl.org/download-2.0.php, it seems like the upstream uses `SDL2` in uppercase too.

```sh-session
$ ls -lA SDL2-2.0.16/x86_64-w64-mingw32/lib
total 15064
drwxr-xr-x 3 plumeus plumeus       18 Oct 14 01:48 cmake
-rw-r--r-- 1 plumeus plumeus 14293518 Aug 11 00:54 libSDL2.a
-rwxr-xr-x 1 plumeus plumeus   483488 Aug 11 00:54 libSDL2.dll.a
-rwxr-xr-x 1 plumeus plumeus     1058 Aug 11 00:54 libSDL2.la
-rw-r--r-- 1 plumeus plumeus   616058 Aug 11 00:54 libSDL2_test.a
-rwxr-xr-x 1 plumeus plumeus      925 Aug 11 00:54 libSDL2_test.la
-rw-r--r-- 1 plumeus plumeus     9422 Aug 11 00:54 libSDL2main.a
-rwxr-xr-x 1 plumeus plumeus      922 Aug 11 00:54 libSDL2main.la
drwxr-xr-x 2 plumeus plumeus       21 Oct 14 01:48 pkgconfig
```

I haven't checked how other distros deal with this, but I think having it in uppercase should be perfectly reasonable.
