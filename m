From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPatches: ath driver: allow setting regulatory domain
Date: Fri, 08 Dec 2023 16:10:36 +0000
Message-ID: <108725.c1847458729@nixpkgs.nixlore.dev>
In-Reply-To: <108725@nixpkgs.nixlore.dev>
References: <108725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108725#issuecomment-1847458729
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veehaitch thanks too! It's great to be able to use NixOS with the nice patches from OpenWRT!

Unfortunatly, I found about this after I created a custom package for patching the module (and not the whole kernel, which would take forever on my machine: https://github.com/PaulGrandperrin/nix-systems/blob/main/packages/kernel-module-ath-patched.nix)

Anyway, since this patch is basically trivial and already part of the NixOS tests (and therefor hydra's build closure), why not include it by default?

- that's one less kernel build for hydra and in the cache
- things will work by default for users without needing to discover this option first


CC @RaitoBezarius because he already changed some kernel conf to make ath easier to use by default in https://github.com/NixOS/nixpkgs/pull/239780.
