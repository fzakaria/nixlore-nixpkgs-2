From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter: Packaging the Flutter engine
Date: Mon, 23 Jan 2023 02:30:59 +0000
Message-ID: <201574.c1399706802@nixpkgs.nixlore.dev>
In-Reply-To: <201574@nixpkgs.nixlore.dev>
References: <201574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201574#issuecomment-1399706802
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, and that's why I am working on being able to build without `leaveDotGit`. I've almost got it working. Currently running into this error:
```
flutter-engine-jit_release> unpacking sources
flutter-engine-jit_release> unpacking source archive /nix/store/4c7vpcdgi62ss7231asy36sppmsql1z6-flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25
flutter-engine-jit_release> source root is flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25
flutter-engine-jit_release> patching sources
flutter-engine-jit_release> configuring
flutter-engine-jit_release> Using prebuilt Dart SDK binary. If you are editing Dart sources and wish to compile the Dart SDK, set `--no-prebuilt-dart-sdk`.
flutter-engine-jit_release> Generating GN files in: /nix/store/ghd4arg0hga5zw1yaknrcrsb7zd8rqgr-flutter-engine-jit_release-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/lib/flutter/out/jit_release
flutter-engine-jit_release> ERROR at //third_party/dart/runtime/bin/BUILD.gn:5:1: Can't load input file.
flutter-engine-jit_release> import("../../build/config/gclient_args.gni")
flutter-engine-jit_release> ^-------------------------------------------
flutter-engine-jit_release> Unable to load:
flutter-engine-jit_release>   /build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/third_party/dart/build/config/gclient_args.gni
flutter-engine-jit_release> I also checked in the secondary tree for:
flutter-engine-jit_release>   /build/flutter-engine-src-857bd6b74c5eb56151bfafe91e7fa6a82b6fee25/src/build/secondary/third_party/dart/build/config/gclient_args.gni
flutter-engine-jit_release> See //flutter/BUILD.gn:101:9: which caused the file to be included.
flutter-engine-jit_release>         "//third_party/dart/runtime/bin:gen_snapshot",
flutter-engine-jit_release>         ^--------------------------------------------
flutter-engine-jit_release>
```
