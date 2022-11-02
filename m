From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incomplete documentation for "build-vm" options (can be used only inside "virtualisation.vmVariant")
Date: Wed, 02 Nov 2022 20:19:33 +0000
Message-ID: <196755.c1301180406@nixpkgs.nixlore.dev>
In-Reply-To: <196755@nixpkgs.nixlore.dev>
References: <196755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196755#issuecomment-1301180406
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they can be used only inside of virtualisation.vmVariant.

This is not entirely correct: it's true that it won't work by default, but only because the module `virtualization/qemu-vm.nix` is not imported by default.

Since this has come up a few times before, I think the time has come for giving this module a proper entry point. My idea would be moving all options under `virtualisation.nixosVM` (open to suggestions), defining a `boot.isVM`, similar to `boot.isContainer` and setting the equivalent of
```
virtualisation.nixosVM.enable = mkDefault boot.isVM
```
