From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Sun, 16 Jan 2022 05:48:23 +0000
Message-ID: <101651.c1013815795@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-1013815795
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox is now running on native RISC-V NixOS. For this I [cheated](https://github.com/zhaofengli/nixos-riscv64/blob/master/pkgs/firefox/default.nix) a little bit by using the X86 version of Node.js during build since a native build of node hangs on node_mksnapshot (more investigation needed). It's only used during the build process and does not affect the results.

![20220115_20h30m23s_grim](https://user-images.githubusercontent.com/2189609/149648787-b05c70c0-de4f-44cc-91e1-9a487cad01f1.png)

If you want to try out Firefox and SuperTuxKart on RISC-V NixOS yourself, I put together [a new graphical image](https://github.com/zhaofengli/nixos-riscv64/releases/tag/2022011500). With VirtIO-GPU + VirGL (use the included `launch.sh`), SuperTuxKart is pretty playable with some texture glitches. Now there are also [more packages](https://github.com/zhaofengli/nixos-riscv64/blob/master/binary-cache/world.nix) in [the binary cache](https://app.cachix.org/cache/unmatched).
