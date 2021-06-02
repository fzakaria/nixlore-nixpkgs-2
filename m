From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Wed, 02 Jun 2021 05:07:11 +0000
Message-ID: <101651.c852725823@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-852725823
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of commits and hours of waiting later, here's NixOS running on a HiFive Unmatched:

![20210601_21h58m22s_grim](https://user-images.githubusercontent.com/2189609/120426213-81de4a80-c324-11eb-802f-61cd7f209a51.png)

This is my [Nixpkgs tree](https://github.com/zhaofengli/nixpkgs/tree/riscv), with most changes submitted as PRs already. A summary of what's required for a bare minimum system closure (checked means it's merged to master/staging):

- [x] #115406 from @oxalica
- [x] #147942 from @oxalica
- [x] #125034
- [x] #125132
- [x] #125150
- [x] #125280
- [x] #125301
- [x] #125323
- [ ] aws-c-common: Add patch for memtrace crash on RISC-V
- [x] #138309 from @hjones2199
- [x] #141817
- [x] #141895

Unmatched-specific bits are in available in [this repo](https://github.com/zhaofengli/unmatched-nixos), with more information being added shortly. A binary cache is available [here](https://app.cachix.org/cache/unmatched), though I'm still in the process of pushing binaries to it.

At this stage, I really, really want to see #115406 merged in the near future :smile: I've made a [simple script](https://gist.github.com/zhaofengli/275d1a0de14eceba90fd4e399af34b5c) to start a riscv64 VM in QEMU using a cross-compiled kernel, in the hope that it will be useful for maintainers without access to RISC-V hardware.

Edit: Note that I did not go the cross-compilation path and everything is built natively (with the help of qemu-user which sometimes does not work). I intend to use the machine as a desktop for a while, which may prove to be difficult due to the lack of a browser :laughing:

---

To keep track of other PRs:

- [x] #126171
- [x] #126173
- [ ] #126434
- [x] #126393
- [x] #126558
- [x] #126561
- [x] #126566
- [x] #106413 from @r-burns
- [x] #140552
- [x] #125451
- [x] #126727
- [x] #143060
- [x] #147665 from @NickCao
