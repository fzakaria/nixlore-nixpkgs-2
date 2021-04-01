From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [20.09] chromium: 89.0.4389.90 -> 89.0.4389.114
Date: Thu, 01 Apr 2021 13:42:13 +0000
Message-ID: <118246.c811917123@nixpkgs.nixlore.dev>
In-Reply-To: <118246@nixpkgs.nixlore.dev>
References: <118246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118246#issuecomment-811917123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -j1 nixos/tests/chromium.nix
error: Package ‘chromium-beta-90.0.4430.51’ in /home/hexa/git/nixos/master/pkgs/applications/networking/browsers/chromium/browser.nix:72 is marked as broken, refusing to evaluate.
```

I'd give this a shot, but it doesn't seem to work for 20.09.

Edit: Oh, you asked for the `nixosTests.chromium` attribute, my bad.

```
1 warning generated.
client_loop: send disconnect: Broken pipe
error: unexpected end-of-file
builder for '/nix/store/mwj5jx4nimybx00hq7vhqmi7ldkrmmfl-chromium-unwrapped-89.0.4389.114.drv' failed with exit code 1
cannot build derivation '/nix/store/zfbrsfz1fxqdhk8diyx74nvwp3zv4yk4-chromium-89.0.4389.114.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vdz323f2l5lhw6f58pj8y9ivcc4nd4gd-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d2ghc972s3rhvrh3rxvwwz8776w4ihdy-nixos-system-machine-20.09pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dyypk3x8hg27hjqj87s1ymk889f66fya-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mgfjnrrbqb1mpnyrzh6h23wz7igh4glw-nixos-test-driver-chromium-stable.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7pjib5ydzbyrbb21vndyx0glycbqz213-vm-test-run-chromium-stable.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7pjib5ydzbyrbb21vndyx0glycbqz213-vm-test-run-chromium-stable.drv' failed
```

I guess I'll retry...
