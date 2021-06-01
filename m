From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Tue, 01 Jun 2021 02:27:27 +0000
Message-ID: <115310.c851759833@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-851759833
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got my server back up, eventually. I did some experimenting and determined the cause of the issue in my case: at some point, I had `boot.loader.efi.canTouchEfiVariables = true;` set, but later commented it out. My system has been defaulting to booting from this old EFI menu entries, and the older `grubx64.efi` they use is not compatible with the grub module files from post-boothole-patch grub.

A thought occurs: if NixOS configured grub installations to use their own, per-installation module files directory, this issue would not have happened. Although I would have also been left unknowingly booting an older grub version, but uh... that honestly doesn't really affect me *at all*, although it would some others.

EDIT: OK, the reason why `boot.loader.efi.canTouchEfiVariables` is commented out on my system is that it is apparently _now_ mutually exclusive with `boot.loader.grub.efiInstallAsRemovalbe = true;`. What the hell? It's perfectly reasonable to want grub installed both to the global EFI location and to its own entry.
