From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Fri, 28 Jul 2023 13:27:02 +0000
Message-ID: <243026.c1655683241@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1655683241
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mneiner, wouldn't your workaround break your system again the next time you run `nixos-rebuild switch` as it writes to your `/boot` directory while adding an entry for the latest generation to the bootloader menu?

Didn't even think about imperatively running the commands you listed. In fact, I didn't in my wildest imagination expect something like `pacman -Rs grub` to be runnable on a NixOS system. Are you perhaps using nix as a package manager on an Arch system or am I just ignorant about the possibilities these days?

[UPDATE]: 🤦🏿‍♂️ I did a poor job of reading the thread and just noticed you're on Arch indeed, so ignore my question above. In your setup, you never run `nixos-rebuild switch` (I'm just trying to understand the typical nix flow for you)?

I would definitely be nervous about directly fiddling around in the `/boot/` directory, so I only dared to point GRUB2 towards the folder but I didn't have the guts to actually change or delete anything in that folder that wasn't a plaintext file that I could trivially modify again later on. 😅
