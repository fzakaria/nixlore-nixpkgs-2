From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Sat, 10 Dec 2022 18:11:31 +0000
Message-ID: <175125.c1345352531@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1345352531
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I extracted [this tree](https://drive.google.com/file/d/1RoSot7YmKyNHX7gVnrL1UdWz1vaKa6CA/view?usp=share_link) from the ISO (SHA-512: `416a25a1ebefde65a7b6d16da022a246b7fd97bdcd7be04b012ad4c13b09184960c880673b9e79eeb578dd10993d4db6f97ff3ad2efcb73fa24460f25c30d4d3`).

Here's some info that I found when debugging this yesterday:
1. This is d9a636e9c634940b8afc1aaa71069d9e5c2a71be
2. `nix/.../nixos/nixpkgs` is a recursive symlink, delete it to save yourself from pain
3. Building the docs from a fresh checkout and trying to repro this does not work, so I'm guessing it may be the random derivations for aarch64-darwin laying around in the tree?
4. To reproduce: `nix-build nixos/release.nix -A iso_minimal.<your system>`, boot the ISO, setup `/mnt`, and run `nixos-install`. Since the Cargo lockfile context discarding patch has been applied, you should see an eval error relating to `matrix-appservice-irc`'s usage of `lib.importJSON`.
