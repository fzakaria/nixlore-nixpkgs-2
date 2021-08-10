From: "alex5nader" <alex5nader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: preserve vapi files
Date: Tue, 10 Aug 2021 18:24:16 +0000
Message-ID: <124913.c896215096@nixpkgs.nixlore.dev>
In-Reply-To: <124913@nixpkgs.nixlore.dev>
References: <124913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124913#issuecomment-896215096
X-GitHub-Login: alex5nader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the rebase I'm no longer able to build `pkgs.pulseaudio` due to a dependency error:
```
98% tests passed, 1 tests failed out of 57

Total Test time (real) =   6.17 sec

The following tests FAILED:
         47 - libical-glib-component (SEGFAULT)
Errors while running CTest
builder for '/nix/store/cw21vvcncxj8pby74gad0fkvwkvgbf96-libical-3.0.10.drv' failed with exit code 8
cannot build derivation '/nix/store/16c57jx8gn74x083c0gh0jl6fnshyznr-bluez-5.60.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z9a47sa1mkzb9gny9a9gwx8zfjqbpi56-pulseaudio-14.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z9a47sa1mkzb9gny9a9gwx8zfjqbpi56-pulseaudio-14.2.drv' failed
```
This error also occurs when building `pkgs.libical` on its own (`nix-build -A libical`).
