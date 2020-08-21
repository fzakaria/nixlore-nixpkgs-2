From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Fri, 21 Aug 2020 10:44:00 +0000
Message-ID: <95797.c678219878@nixpkgs.nixlore.dev>
In-Reply-To: <95797@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#issuecomment-678219878
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 Things:

1. There are afew extra projects that are part of the repository, maybe you could check which one could be built and installed along the tracker itself? `hvl2wav/makefile` in particular looks useful, maybe also `Replayer_Windows/Makefile` if `stdenv.hostPlatform.isWindows`.

2. This hardcodes `Makefile.linux` for `platforms.all`. I think the Darwin build stuff is under `sdl/osx/xcode/(Hivelytracker.xcodeproj/)`, maybe this can be built with `xcbuild` / `xcbuildHook`? (The hypothetical Windows build would be `sdl/Makefile`.)
