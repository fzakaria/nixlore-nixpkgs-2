From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages_5_4_hardened.kernel: fix broken KConfig
Date: Tue, 30 May 2023 21:18:05 +0000
Message-ID: <235027.c1569116011@nixpkgs.nixlore.dev>
In-Reply-To: <235027@nixpkgs.nixlore.dev>
References: <235027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235027#issuecomment-1569116011
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `linuxKernel.packages.linux_5_4_hardened.kernel` which is what most users and external modules would use.

This does also partially fix `linuxKernel.kernels.linux_5_4_hardened`, but that is still broken because it is missing the `stdenv` override and breaking the gcc config options. (See https://github.com/NixOS/nixpkgs/issues/233268#issuecomment-1568664478)

That other issue might also be why the other hardened kernels are marked as broken even though the `linuxKernel.packages` derivations compile without issues.

EDIT: I havent touched the mismatched `linuxKernel.kernels` and `linuxKernel.packages` in [`top-level/linux-kernels.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/linux-kernels.nix) because I'm not sure why it is structured as two separate sets.
