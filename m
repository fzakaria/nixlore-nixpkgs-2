From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild build-vm-with-booloader" with systemd-boot is broken again
Date: Sun, 20 Dec 2020 14:58:50 +0000
Message-ID: <107255.c748618588@nixpkgs.nixlore.dev>
In-Reply-To: <107255@nixpkgs.nixlore.dev>
References: <107255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107255#issuecomment-748618588
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the question is, where to set `virtualisation.useEFIBoot = true` (or `mkDefault config.boot.loader.systemd-boot.enable`)?

I see at least these places where conditionally adding it could make sense:

* Call site: https://github.com/NixOS/nixpkgs/blob/647cc06986c1ae4a2bb05298e0cf598723e42970/nixos/default.nix#L19-L26
* Option declaration, in qemu-vm.nix: https://github.com/NixOS/nixpkgs/blob/647cc06986c1ae4a2bb05298e0cf598723e42970/nixos/modules/virtualisation/qemu-vm.nix#L485-L487
* Implementation, in qemu-vm.nix: https://github.com/NixOS/nixpkgs/blob/647cc06986c1ae4a2bb05298e0cf598723e42970/nixos/modules/virtualisation/qemu-vm.nix#L597-L598
* In the systemd-boot.nix module: https://github.com/NixOS/nixpkgs/blob/647cc06986c1ae4a2bb05298e0cf598723e42970/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L129-L131
