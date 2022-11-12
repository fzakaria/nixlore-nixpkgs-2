From: "jonseitz" <jonseitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi 19.4 build hangs at installCheckPhase
Date: Sat, 12 Nov 2022 02:57:21 +0000
Message-ID: <200635.c1312332652@nixpkgs.nixlore.dev>
In-Reply-To: <200635@nixpkgs.nixlore.dev>
References: <200635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200635#issuecomment-1312332652
X-GitHub-Login: jonseitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit more testing, and the issue does seem to be related to running `kodi` via `qemu-aarch64-static` and `systemd-binfmt` while building. I tested a native `x86_64` version of `kodi` installed from `pacman` and `kodi --version` runs and exits as expected. Similarly, running the nix-build `aarch64` package on the raspberry pi runs and exits as expected.

I also grabbed an `aarch64` build from [hydra](https://hydra.nixos.org/build/198436967) and running that via `qemu-aarch64-static` on the same Arch box also hangs without exiting. (For good measure I also pulled down [an `x86_64` build](https://hydra.nixos.org/build/198434619) and it works correctly).
