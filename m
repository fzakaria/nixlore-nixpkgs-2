From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eureka-editor: mark broken on darwin
Date: Thu, 05 Nov 2020 12:55:16 +0000
Message-ID: <102775.c722360276@nixpkgs.nixlore.dev>
In-Reply-To: <102775@nixpkgs.nixlore.dev>
References: <102775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102775#issuecomment-722360276
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`broken = stdenv.hostPlatform.isDarwin` seems better to me, see [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-allow-unsupported-system):

> The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy. If a program ought to work on a certain platform, but doesn't, the platform should be included in `meta.platforms`, but marked as broken with e.g. `meta.broken = !hostPlatform.isWindows`.

It *should* work on Darwin: The source code has an `osx` directory for Darwin-specific code / build instructions and the website offers a DMG file to install a precompiled app bundle for macOS users.

I'm checking the source code of the latest git revision and it looks like `Makefile` unlike `CMakeLists.txt` never touches the `osx` directory that contains the missing `OSXCalls.h` file. A package update & move to CMake might be worth a try if you want to get this running on Darwin?
