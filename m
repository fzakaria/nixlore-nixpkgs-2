From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-fhs-userenv: fixes for mount points
Date: Tue, 26 Jan 2021 14:59:13 +0000
Message-ID: <110825.c767600600@nixpkgs.nixlore.dev>
In-Reply-To: <110825@nixpkgs.nixlore.dev>
References: <110825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110825#issuecomment-767600600
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 110825` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- houdini
- quartus-prime-lite

  74 packages built:

- Sylk
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- appimage-run
- appimage-run-tests
- apple-music-electron
- arduino-ci
- arduino-cli
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- chrysalis
- clonehero
- conda
- deltachat-electron
- devdocs-desktop
- dropbox
- dropbox-cli
- electronplayer
- esphome
- fahclient
- flutter (flutterPackages.stable)
- flutter-beta (flutterPackages.beta)
- flutter-dev (flutterPackages.dev)
- hover
- irccloud
- joplin-desktop
- keeweb
- kodiPlugins.steam-launcher
- ledger-live-desktop
- left4gore-bin
- lens
- lightworks
- lunar-client
- lutris
- lutris-free
- marktext
- mate.caja-dropbox
- minetime
- molotov
- mycrypto
- notable
- nuclear
- p3x-onenote
- platformio
- plex
- plexamp
- protontricks
- radicle-upstream
- rambox-pro
- runwayml
- sidequest
- ssb-patchwork
- standardnotes
- station
- steam
- steam-run
- steam-run-native
- steamcmd
- timeular
- tusk
- unityhub
- vmware-horizon-client
- wootility
- zettlr
- zulip

Quartus and Houdini failed to build because they're proprietary applications with non-public links to download their application and/or dependency, generating an error like this:
```
builder for '/nix/store/dvjhy3jw3ada0qmngl824nrf864k649q-QuartusLiteSetup-20.1.0.711-linux.run.drv' failed with exit code 1; last 10 log
lines:
  ***
  Unfortunately, we cannot download file QuartusLiteSetup-20.1.0.711-linux.run automatically.
  Please go to https://fpgasoftware.intel.com/20.1/?edition=lite&platform=linux to download it yourself, and add it to the Nix store
  using either
    nix-store --add-fixed sha256 QuartusLiteSetup-20.1.0.711-linux.run
  or
    nix-prefetch-url --type sha256 file:///path/to/QuartusLiteSetup-20.1.0.711-linux.run

  ***
```
```
builder for '/nix/store/yn339vhzjihjx9gy1dfcm8qc2g0h2j61-houdini-17.5.327-linux_x86_64_gcc6.3.tar.gz.drv' failed with exit code 1; last 1
0 log lines:
  Download it from https://www.sidefx.com and add it to the nix store with:

      nix-prefetch-url <URL>

  This can't be done automatically because you need to create an account on
  their website and agree to their license terms before you can download
  it. That's what you get for using proprietary software.

  ***
```
So it seems fine.
