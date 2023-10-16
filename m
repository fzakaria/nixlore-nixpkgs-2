From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Mon, 16 Oct 2023 04:32:23 +0000
Message-ID: <212328.c1763709147@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-1763709147
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there was a regression for x86_64 after adding the aarch64 fix.
```
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/libxml/src/config.sub
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/libpng/config.sub
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/icu/source/config.sub
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/libxml/src/config.guess
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/libpng/config.guess
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/icu/source/config.guess
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> configuring
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> Generating GN files in: /nix/store/3z7k7s555cnd04fy8jqxr5a4vpqxpw1c-flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b/out/host_debug
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> ERROR at //third_party/angle/BUILD.gn:1159:9: Undefined identifier in string expansion.
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b>       "$wayland_dir/egl",
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b>         ^----------
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> "wayland_dir" is not currently in scope.
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b> See //flutter/shell/common/BUILD.gn:342:9: which caused the file to be included.
flutter-engine-a794cf2681c6c9fe7b260e0e84de96298dc9c18b>         "//third_party/angle:libEGL_static"
```
