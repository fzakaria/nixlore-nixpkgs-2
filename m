From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Sun, 06 Feb 2022 05:19:25 +0000
Message-ID: <151082.c1030754603@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-1030754603
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Has this broken the virtualisation options in qemu-vm.nix? I can't set e.g. `virtualisation.cores = 4;` and use `nix-build ./nixpkgs/nixos --arg configuration ./configuration.nix -A vm`. I get ``error: The option `virtualisation.cores' does not exist.``~~

EDIT: Oh I see, I had to add `imports = [./nixos/modules/virtualisation/qemu-vm.nix];`
