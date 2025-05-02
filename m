From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: BlueBubbles
Date: Fri, 02 May 2025 22:44:17 +0000
Message-ID: <236891.c2848232763@nixpkgs.nixlore.dev>
In-Reply-To: <236891@nixpkgs.nixlore.dev>
References: <236891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236891#issuecomment-2848232763
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took an initial swing at this, getting stuck on CMake trying to fetch the objectbox dependency; cf. https://github.com/objectbox/objectbox-dart/issues/548#issuecomment-1676601632 and https://gist.github.com/jordanisaacs/64590ccc801d3cfd29567c92bc58fbc4 for another attempt I've stumbled across that seem to be getting stuck at the same point.

Here's my progress, in the event anyone knows how to approach this issue.
```nix
flutter.buildFlutterApplication rec {
  pname = "BlueBubbles";
  version = "1.15.4+73-desktop";

  src = fetchFromGitHub {
    owner = "BlueBubblesApp";
    repo = "bluebubbles-app";
    rev = "refs/tags/v${version}";
    sha256 = "sha256-+JCj4EuwFbzE4u+7iJ+v9FQuLVt1tozwBufw+eL5usk=";
  };

  autoPubspecLock = src + "/pubspec.lock";

  gitHashes = {
    desktop_webview_auth = "sha256-n3lvYFUzm/1sCwQBJ3Ovup4Mq7lqGJ17ktk3TJrHhKE=";
    disable_battery_optimization = "sha256-IsfclmbdLvju+0VWElFz9brdVntRESFB+PF8UPJBL2E=";
    firebase_dart = "sha256-jq4Y5ApGPrXcLN3gwC9NuGN/EQkl5u64iMzL8KG02Sc=";
    gesture_x_detector = "sha256-H3OJxDhESWwnpRky9jS9RIBiZ7gSqWQ/j0x/1VvRb5M=";
    local_notifier = "sha256-0vajd2XNGpV9aqywbCUvDC2SLjwxh1LmshTa5yttQUI=";
    permission_handler_windows = "sha256-9h0wEOgY6gtqaSyH9x2fbvH8Y0EfoVs/qNqwwI5d18k=";
    video_thumbnail = "sha256-7IbKg6bBA5D8ODwMNwJqIohTCbAox56TMgoI07CbrPw=";
  };

  buildInputs = with pkgs; [
    webkitgtk_4_1
    libnotify
  ];
}
```
Relevant bit of the build log:
```
[  +42 ms] Building Linux application...
[   +3 ms] executing: [build/linux/x64/release/] cmake -G Ninja -DCMAKE_BUILD_TYPE=Release -DFLUTTER_TARGET_PLATFORM=linux-x64 /build/source/linux
[ +231 ms] -- The CXX compiler identification is Clang 19.1.7
[  +12 ms] -- Detecting CXX compiler ABI info
[ +215 ms] -- Detecting CXX compiler ABI info - done
[  +78 ms] -- Check for working CXX compiler: /nix/store/32jfd5s845ys74nkzlgsh7cnq83y4lri-clang-wrapper-19.1.7/bin/clang++ - skipped
[        ] -- Detecting CXX compile features
[        ] -- Detecting CXX compile features - done
[  +92 ms] -- Found PkgConfig: /nix/store/bbp56ai8w43xkfisar83h37imjdlcx6r-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
[        ] -- Checking for module 'gtk+-3.0'
[  +27 ms] --   Found gtk+-3.0, version 3.24.49
[ +294 ms] -- Checking for module 'glib-2.0'
[  +21 ms] --   Found glib-2.0, version 2.82.5
[  +55 ms] -- Checking for module 'gio-2.0'
[  +23 ms] --   Found gio-2.0, version 2.82.5
[ +102 ms] -- Checking for module 'webkit2gtk-4.1'
[  +30 ms] --   Found webkit2gtk-4.1, version 2.46.6
[ +337 ms] -- Checking for module 'libnotify'
[  +24 ms] --   Found libnotify, version 0.8.3
[ +130 ms] -- Checking for module 'mpv'
[   +4 ms] --   No package 'mpv' found
[        ] -- Checking for module 'epoxy'
[  +24 ms] --   Found epoxy, version 1.5.10
[  +75 ms] CMake Warning (dev) at /nix/store/ad4c8nx2lkjs4zq0sj9jdpn7w45v9ccs-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1953 (message):
[   +1 ms]   Calling FetchContent_Populate(objectbox-download) is deprecated, call
[        ]   FetchContent_MakeAvailable(objectbox-download) instead.  Policy CMP0169 can
[        ]   be set to OLD to allow FetchContent_Populate(objectbox-download) to be
[        ]   called directly for now, but the ability to call it with declared details
[        ]   will be removed completely in a future version.
[        ] Call Stack (most recent call first):
[        ]   flutter/ephemeral/.plugin_symlinks/objectbox_flutter_libs/linux/CMakeLists.txt:68 (FetchContent_Populate)
[        ] This warning is for project developers.  Use -Wno-dev to suppress it.
[+85101 ms] [1/9] Creating directories for 'objectbox-download-populate'
[        ] [1/9] Performing download step (download, verify and extract) for 'objectbox-download-populate'
[        ] -- Downloading...
[        ]    dst='/build/source/build/linux/x64/release/_deps/objectbox-download-subbuild/objectbox-download-populate-prefix/src/objectbox-linux-x64.tar.gz'
[        ]    timeout='none'
[        ]    inactivity timeout='none'
[        ] -- Using src='https://github.com/objectbox/objectbox-c/releases/download/v4.0.2/objectbox-linux-x64.tar.gz'
[        ] -- Retrying...
```
I haven't done anything with Flutter before, so it's a bit unclear to me where cmake is getting called from. Presumably though, one could add `-DFETCHCONTENT_FULLY_DISCONNECTED=ON` and `-DFETCHCONTENT_SOURCE_DIR_OBJECTBOX-DOWNLOAD=${prefetchedObjectbox}` to it. Thoughts? Would welcome anyone's input.
