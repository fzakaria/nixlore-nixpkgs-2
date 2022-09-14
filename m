From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flutter: 3.0.4 -> 3.3.3, flutter.dart: 2.17.5 -> 2.18.2, add a flutter2 package for "legacy" dependents
Date: Wed, 14 Sep 2022 18:23:53 +0000
Message-ID: <189338.c1247145174@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338#issuecomment-1247145174
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this out with an existing app that's been updated to use the new flutter versions. flutter run, flutter pub get and dart's lsp server work without a hitch for me.
The builds for firmware-updater and fluffychat are broken again though:
```
error: builder for '/nix/store/xg95470ihsj0wbaaf8jvv60annxi3h7h-firmware-updater-unstable-deps-flutter-v3.3.2-x86_64-linux.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       > Downloading linux-x64/linux-x64-flutter-gtk tools...             2,420ms
       > Downloading linux-x64-profile/linux-x64-flutter-gtk tools...      1,512ms
       > Downloading linux-x64-release/linux-x64-flutter-gtk tools...      1,263ms
       >
       > 💪 Building with sound null safety 💪
       >
       > Building Linux application...                                           
       > CMake is required for Linux development.
       > It is likely available from your distribution (e.g.: apt install cmake), or can be downloaded from https://cmake.org/download/
       > mv: cannot stat '.packages': No such file or directory
       For full logs, run 'nix log /nix/store/xg95470ihsj0wbaaf8jvv60annxi3h7h-firmware-updater-unstable-deps-flutter-v3.3.2-x86_64-linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/gpql8ygm4x4n9r8hwc40m3k5cg1c864b-firmware-updater-unstable.drv' failed to build
```

Should those packages use their own flutter versions to build and should a flutter_2 package be added? (https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1180170875)
