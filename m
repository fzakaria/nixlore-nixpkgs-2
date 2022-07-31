From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Sun, 31 Jul 2022 20:33:43 +0000
Message-ID: <146751.c1200495133@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#issuecomment-1200495133
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does [GitLab search for /usr](https://gitlab.com/search?project_id=20328305&search=%2Fusr) matter? It seems that most of them are /usr/share/asusd and /usr/share/rog-gui, which I think should be replaced by $out/share.

I patched those in the latest commit.

> * [daemon/src/ctrl_rog_bios.rs#L183](https://gitlab.com/asus-linux/asusctl/-/blob/e99d8766fcc9ba1ebd31abaca9043c5d79f5fd80/daemon/src/ctrl_rog_bios.rs#L183): `/usr/bin/chattr` -> `${e2fsprogs}/bin/chattr`

Also patched.

Confirmed patches to be working by calling `strings result/bin/asusd | grep /anime/custom/sonic-run.gif`. It showed up with the right `/nix/store/` path.

> * [daemon/src/ctrl_rog_bios.rs#L15-L16](https://gitlab.com/asus-linux/asusctl/-/blob/e99d8766fcc9ba1ebd31abaca9043c5d79f5fd80/daemon/src/ctrl_rog_bios.rs#L15-L16): `/usr/sbin/update-initramfs` and `/usr/bin/dracut`, which sounds more complicated. See [daemon/src/ctrl_rog_bios.rs#L279](https://gitlab.com/asus-linux/asusctl/-/blob/e99d8766fcc9ba1ebd31abaca9043c5d79f5fd80/daemon/src/ctrl_rog_bios.rs#L279) for example.


It doesn't make sense to patch this. We don't have update-initramfs. Anyone using asusctl could just add the needed modules in their NixOS configuration. I personally think these kinds of things are better fit for [nixos-hardware](https://github.com/NixOS/nixos-hardware) and not tightly coupled to asusctl nor its daemon.
