From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 04 Oct 2022 20:41:45 +0000
Message-ID: <193336.r1130528803@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#pullrequestreview-1130528803
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for tackling this! I couldn't find all ends where `hostPkgs` needs to be pulled through.

I've tried running `nix build -L .#nixosTests.doas` with `--system aarch64-darwin` and `--system x86_64-darwin`. It worked fine with `aarch64` and expectedly broke on `x86_64`. I'm on M1 Mac and QEMU command line currently doesn't support running non-native architecture (needs some tweaks, if that's possible). Would it be possible to warn user about this somehow?

I've also tried running `boot.uefiUsb`, but Nix segfaults on evaluation on my machine for some reason.

Would it be possible to add some of these tests on Hydra, so that we can be sure that this will not get broken in the future?
