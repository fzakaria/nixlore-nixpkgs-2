From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] quartus-prime-lite: improvements & fixes
Date: Tue, 10 Oct 2023 20:54:28 +0000
Message-ID: <257089.c1756234728@nixpkgs.nixlore.dev>
In-Reply-To: <257089@nixpkgs.nixlore.dev>
References: <257089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257089#issuecomment-1756234728
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qsys-edit` needs `dejavu_fonts` added to its requirements in order to launch and `gnumake` in order to generate HDL, that needs to be addressed so that works properly. Not a new problem but worth finally fixing.

Some other suggestions you might or might not consider taking:
1. I have made [this change](https://github.com/tpwrules/de10_nano_nixos_demo/commit/469847755c215c4c4efa46606933d31b12ea66ae) to allow Quartus to run under e.g. QEMU binfmt_misc emulation.
2. A "negative interaction" between older kernels and current coreutils causes the `cp` which moves the installers into the temporary directory to fail on my system. I had to replace with `cat [src] > [dst]` to fix. Might be nice to patch here until coreutils gets [patched](https://github.com/NixOS/nixpkgs/pull/222314#issuecomment-1675056578) and makes it [into nixpkgs](https://github.com/NixOS/nixpkgs/pull/252165).

Other than that, I was able to generate a design with Qsys then synthesize it with Quartus both as GUI apps and in the Nix sandbox. I was also able to USB blast my design onto a board. I did not check Modelsim.
