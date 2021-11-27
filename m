From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Sat, 27 Nov 2021 10:37:45 +0000
Message-ID: <143847.c980538166@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-980538166
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why wouldn't `sudo bootctl install` the right thing? What could have happened for @doronbehar 

1. Existing nixpkgs version the system is running from includes broken systemd version (v249.4/5)
2. `sudo bootctl install` force installs that broken version (any nixpkgs version after https://github.com/NixOS/nixpkgs/commit/64556974b6674338a227d559975c9b4710f6e751) 
3. `nixos-rebuild` attempts to update systemd to v249.5+patch set resulting in a noop because the versions are the same

For debugging you need to make https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L231-L267 happy. The first branch of the if is applicable with `--install-bootloader` is set for `nixos-rebuild`. If using `--install-bootloader` doesn't work (check you've got a nixpkgs version including https://github.com/NixOS/nixpkgs/issues/144007) you can try messing around with a custom copy of systemd just for the bootloader following this comment https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-956343067.
