From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] asusctl: init and nixos/asusd: init
Date: Sun, 31 Jul 2022 16:08:39 +0000
Message-ID: <146751.c1200453478@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751#issuecomment-1200453478
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does [GitLab search for `/usr`] matter? It seems that most of them are `/usr/share/asusd` and `/usr/share/rog-gui`, which I think should be replaced by `$out/share`.

Exceptions are:
- [daemon/src/ctrl_rog_bios.rs#L183]: `/usr/bin/chattr` -> `${e2fsprogs}/bin/chattr`
- [daemon/src/ctrl_rog_bios.rs#L15-L16]: `/usr/sbin/update-initramfs` and `/usr/bin/dracut`, which sounds more complicated. See [daemon/src/ctrl_rog_bios.rs#L279] for example.

[GitLab search for `/usr`]: https://gitlab.com/search?project_id=20328305&search=%2Fusr

[daemon/src/ctrl_rog_bios.rs#L183]: https://gitlab.com/asus-linux/asusctl/-/blob/e99d8766fcc9ba1ebd31abaca9043c5d79f5fd80/daemon/src/ctrl_rog_bios.rs#L183

[daemon/src/ctrl_rog_bios.rs#L15-L16]: https://gitlab.com/asus-linux/asusctl/-/blob/e99d8766fcc9ba1ebd31abaca9043c5d79f5fd80/daemon/src/ctrl_rog_bios.rs#L15-L16

[daemon/src/ctrl_rog_bios.rs#L279]: https://gitlab.com/asus-linux/asusctl/-/blob/e99d8766fcc9ba1ebd31abaca9043c5d79f5fd80/daemon/src/ctrl_rog_bios.rs#L279
