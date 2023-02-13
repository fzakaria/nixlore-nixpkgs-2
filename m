From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: actually set updateScript
Date: Mon, 13 Feb 2023 22:27:55 +0000
Message-ID: <216234.r1296538744@nixpkgs.nixlore.dev>
In-Reply-To: <216234@nixpkgs.nixlore.dev>
References: <216234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216234#pullrequestreview-1296538744
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just tested the update script (to make sure it didn't break in the meantime), and it seems to work:
```
[nix-shell:~/.cache/nixpkgs-review/pr-216234/nixpkgs]$ nix-shell maintainers/scripts/update.nix --argstr package linux-firmware

Going to be running update for following packages:
 - linux-firmware-20221214

Press Enter key to continue...

Running update for:
 - linux-firmware-20221214: UPDATING ...
 - linux-firmware-20221214: DONE.

Packages updated!

[nix-shell:~/.cache/nixpkgs-review/pr-216234/nixpkgs]$ nix-build -A linux-firmware
this derivation will be built:
  /nix/store/z3rf0ykn9avcd7ly66p55mqs7nfpnwh2-linux-firmware-20230210.drv
resolved derivation: '/nix/store/z3rf0ykn9avcd7ly66p55mqs7nfpnwh2-linux-firmware-20230210.drv' -> '/nix/store/0pa9hfnhb55zdsmi304sg85rpg5737vq-linux-firmware-20230210.drv'...
building '/nix/store/0pa9hfnhb55zdsmi304sg85rpg5737vq-linux-firmware-20230210.drv'...
unpacking sources
unpacking source archive /nix/store/72asl3sjb7gpm1iilb2ykm002glix76b-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/561wgc73s0x1250hrgp7jm22hhv7yfln-bash-5.2-p15/bin/bash
make: Nothing to be done for 'all'.
installing
install flags: SHELL=/nix/store/561wgc73s0x1250hrgp7jm22hhv7yfln-bash-5.2-p15/bin/bash DESTDIR=\$\(out\) install
install -d /nix/store/lnwiqswvakm3k8mfnrrf9qil2cdnl2g4-linux-firmware-20230210/lib/firmware
./copy-firmware.sh /nix/store/lnwiqswvakm3k8mfnrrf9qil2cdnl2g4-linux-firmware-20230210/lib/firmware
/nix/store/lnwiqswvakm3k8mfnrrf9qil2cdnl2g4-linux-firmware-20230210
```

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
