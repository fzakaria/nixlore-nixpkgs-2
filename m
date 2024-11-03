From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.binfmt.emulatedSystems requires compiling QEMU
Date: Sun, 03 Nov 2024 05:23:22 +0000
Message-ID: <221056.c2453302216@nixpkgs.nixlore.dev>
In-Reply-To: <221056@nixpkgs.nixlore.dev>
References: <221056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221056#issuecomment-2453302216
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct that this is fixed by #314998?  qemu-user as shown above was abstracted out as an argument to qemu called `userOnly`, and `qemu-user = qemu.override { userOnly=true; }` was added to `all-packages.nix`. `boot.binfmt.emulatedSystems` now refers to it directly.

Interestingly, even using `pkgsStatic.qemu-user` didn't seem to require a recompile for me; is pkgsStatic partially covered by Hydra now? Or maybe I just looked away for too long and didn't notice it compiling lol. I would've expected `pkgs.qemu-user` to be cached but not `pkgsStatic.qemu-user`.
