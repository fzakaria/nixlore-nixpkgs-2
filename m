From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpm2-tss: fix build on nix 2.3
Date: Wed, 02 Aug 2023 17:09:11 +0000
Message-ID: <246547.c1662620514@nixpkgs.nixlore.dev>
In-Reply-To: <246547@nixpkgs.nixlore.dev>
References: <246547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246547#issuecomment-1662620514
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested that tpm2-tss builds without this pr by installing Ubuntu 22.04 in vm
installing `https://nixos.org/releases/nix/nix-2.3.16/install` (no --daemon so single-user mode since I suspected you have single-user(because you said (as root, must not talk to the daemon) on master to see the problem.), but multi-user should work too)
then cloning nixpkgs
then
`nix-build -A tpm2-tss` to get the necessary build time deps
then `nix-build -A tpm2-tss --check`

No errors, your installation appears to be broken.
