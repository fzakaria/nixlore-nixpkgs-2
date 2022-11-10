From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu-2.1.2: build failure on aarch64-darwin, curses.h not found
Date: Thu, 10 Nov 2022 16:14:44 +0000
Message-ID: <200273.c1310538792@nixpkgs.nixlore.dev>
In-Reply-To: <200273@nixpkgs.nixlore.dev>
References: <200273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200273#issuecomment-1310538792
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/6a378e9c44064628234a1c783504f5a1ea833e11 `binutils: 2.38 -> 2.39` update looks most plausible breakage, but unfortunately from your build log it's not clear at all how binutils is implicated in headers search.

Looking at `master` hydra it looks like `ncdu` does not fail on at least `ncdu.x86_64-darwin` https://hydra.nixos.org/eval/1785148?filter=ncdu&compare=1785130&full=#tabs-still-fail

Looking at `staging-next` (has `aarch64-darwin`): `ncdu` builds successfully there as well: https://hydra.nixos.org/eval/1785128?filter=ncdu&compare=1785087&full=#tabs-still-fail

Does `stagind-next` build fail for you as well?  Should be a matter of running `$ nix build github:NixOS/nixpkgs/staging-next#ncdu` (or equivalent) to test.

Do you know what is different from your setup and hydra? Which `nixpkgs` commit do you run?

Raw logs are not very verbose: https://hydra.nixos.org/log/cmmlhndki9702fghh3x363zwpx706ws4-ncdu-2.1.2.drv. Try adding a bit of verbosity to `zig` to get something material out of it (maybe $CC execution?).
