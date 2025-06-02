From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find libffmpeg.so
Date: Mon, 02 Jun 2025 13:09:42 +0000
Message-ID: <104340.c2930643535@nixpkgs.nixlore.dev>
In-Reply-To: <104340@nixpkgs.nixlore.dev>
References: <104340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104340#issuecomment-2930643535
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the nix version of Discord uses the discord vendored version of `ffmpeg.so`. It's located in `$out/opt/Discord/`

hi!  thanks a lot for sharing this crucial info.

i was trying to package an electron application with nix, and was a bit stuck at how to define the `installPhase` after completion of the buildPhase.  so, i tried to look up `karu` package as a reference of what files to copy where.

https://github.com/NixOS/nixpkgs/blob/48246c994721aad577800603b3d7febf02ad75d8/pkgs/by-name/ku/kuro/package.nix#L49-L82

and after reading your input i realised that that application contains lots of resources as well.  now:

* the `*.bin` goes into `$out/bin/`, right?  and
* do all the `*.so` go into `$out/opt/` or `$out/shared/lib/$pname/` ?

```console
$ lsd -1 *.so *.bin
libEGL.so
libffmpeg.so
libGLESv2.so
libvk_swiftshader.so
snapshot_blob.bin
theia-ide-electron-app.bin
v8_context_snapshot.bin

$ lsd -A1 --classify 
chrome-sandbox*
chrome_100_percent.pak
chrome_200_percent.pak
chrome_crashpad_handler*
icudtl.dat
libEGL.so*
libffmpeg.so*
libGLESv2.so*
libvk_swiftshader.so*
libvulkan.so.1*
LICENSE.electron.txt
LICENSES.chromium.html
resources.pak
snapshot_blob.bin
theia-ide-electron-app*
theia-ide-electron-app.bin*
v8_context_snapshot.bin
vk_swiftshader_icd.json
locales/
resources/

```
