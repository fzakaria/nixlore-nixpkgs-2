From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault running Android emulator provided by androidenv.composeAndroidPackages
Date: Mon, 06 Mar 2023 23:44:10 +0000
Message-ID: <219745.c1457224656@nixpkgs.nixlore.dev>
In-Reply-To: <219745@nixpkgs.nixlore.dev>
References: <219745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219745#issuecomment-1457224656
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick answer! I also have `CC=gcc` in my environment.

One thing I noticed different in the outputs of our runs is mine has the following line:

```
INFO    | Info: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway. ((null):0, (null))
```

I tried setting that environment variable but got a different error (and running the emulator under `nix develop -i` triggers this error as well):

```
$ QT_QPA_PLATFORM=wayland emulator -avd cmdline-created-android
INFO    | Android emulator version 31.3.14.0 (build_id 9322596) (CL:N/A)
emulator: INFO: Found systemPath /nix/store/4rajkmxxg1zj6l2gbirqcamv6xhixl79-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64/
INFO    | Duplicate loglines will be removed, if you wish to see each indiviudal line launch with the -log-nofilter flag.
INFO    | Info: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway. ((null):0, (null))

INFO    | Warning: Could not find the Qt platform plugin "wayland" in "/nix/store/pqv3rgrv790myywlk8qlcrvf50h7mj3k-emulator-31.3.14/libexec/android-sdk/emulator/lib64/qt/plugins" ((null):0, (null))

Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
 ((null):0, (null))
INFO    | Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
 ((null):0, (null))

Aborted (core dumped)
```

Which is strange, since it says it's ignoring XDG_SESSION_TYPE again, but then crashes with a very different error.

Suspecting my graphical stack, I tried using `-no-window`, and indeed it doesn't crash (only last lines pasted):

```
$ emulator -avd cmdline-created-android -no-window
...
...
INFO    | setDisplayConfigs w 320 h 640 dpiX 160 dpiY 160
INFO    | boot completed
INFO    | boot time 19692 ms
INFO    | Increasing screen off timeout, logcat buffer size to 2M.
INFO    | Revoking microphone permissions for Google App.
```

So it seems it might be Wayland + my GPU/driver?

Oh, before I finish this, I discovered a new option and tried it, and it worked! It's `emulator -avd cmdline-created-android -gpu swiftshader_indirect`.

I wonder if we should dismiss all of this as a non-supported LLVM thing in my driver/graphical stack or not? Or if at least `nix develop -i` should've worked?
