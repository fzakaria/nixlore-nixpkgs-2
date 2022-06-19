From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: allow tests to customize partition layout
Date: Sun, 19 Jun 2022 17:48:54 +0000
Message-ID: <177963.c1159783455@nixpkgs.nixlore.dev>
In-Reply-To: <177963@nixpkgs.nixlore.dev>
References: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963#issuecomment-1159783455
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for being a bit slow with the PR. I just accidentally destroyed my filesystem (unrelated to this issue) so I'm currently busy restoring things from backups. 😓

About using `mkForce`: `mkVMOverride` (which is used in `qemu-vm.nix`) has a higher priority than `mkForce`. Does that mean we should change the priority of `mkVMOverride` to give `mkForce` precedence? Or are you suggesting we use something else instead of `mkVMOverride` for the bootloader and filesystem options required here?
