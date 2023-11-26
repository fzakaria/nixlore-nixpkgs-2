From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Sun, 26 Nov 2023 15:09:57 +0000
Message-ID: <254992.c1826809171@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1826809171
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That test emulates the network mode for setting up an ADS-1200, you don't actually need to have one (or any scanner at all really) to run and fix the integration test. You can run it yourself from your branch by running `nix-build --no-out-link nixos/tests/brscan5.nix` in the root of your clone of the nixpkgs repository.

The test is defined in this file: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/brscan5.nix

It makes sure that after setting up the pretend scanners via the [`hardware.sane.brscan5.netDevices`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/sane_extra_backends/brscan5.nix) NixOS option, `scanimage` successfully detects the configured network scanners that were configured by [this package](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix).
