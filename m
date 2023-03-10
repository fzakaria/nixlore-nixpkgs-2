From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Fri, 10 Mar 2023 19:41:09 +0000
Message-ID: <219745.c1464321101@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1464321101
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have libvirtd enabled and my user belongs to the `libvirtd` group, so I think sadly it's something else.

I ran the emulator with `QT_DEBUG_PLUGINS=1` set and found that xcb might be kind of a red herring since it's actually loaded like many other plugins that appear in stdout:

```
INFO    | Debug: QFactoryLoader::QFactoryLoader() looking at "/nix/store/pqv3rgrv790myywlk8qlcrvf50h7mj3k-emulator-31.3.14/libexec/android-sdk/emulator/lib64/qt/plugins/platforms/libqxcb.so" ((null):0, (null))

INFO    | Debug: Got keys from plugin meta data ("xcb") ((null):0, (null))
```

However, I think the key in the original error is that xcb is a **platform** plugin, and indeed it's the only one in the folder:

```
$ ls /nix/store/pqv3rgrv790myywlk8qlcrvf50h7mj3k-emulator-31.3.14/libexec/android-sdk/emulator/lib64/qt/plugins/platforms/
libqxcb.so
```

So my hypothesis is that running this on XWayland is broken, but not on pure X, but that still doesn't cover why that strange LLVM error is happening. I do have qt5 installed independently, but I don't see any wayland-like platform there:

```
$ ls /nix/store/w1700kgv91n8aliqc0zmww4ijhq4sh4c-qtbase-5.15.5-bin/lib/qt-5.15.5/plugins/platforms
libqeglfs.so  libqlinuxfb.so  libqminimalegl.so  libqminimal.so  libqoffscreen.so  libqvnc.so  libqxcb.so
```

There is a `qtwayland` in nixpkgs, but the names of the libraries in that don't resemble something that could work. Also, I don't know how to make the emulator look for platform plugins in other folders anyway. Some people in the internet mention a `QT_QPA_PLATFORM_PLUGIN_PATH` variable for that, but it seems to be ignored when I set it.

Anyway, this is starting to look like a XWayland/QT bug. I'm not sure if I'll keep investigating as I found a workaround, but I'll keep posting in case I do.
