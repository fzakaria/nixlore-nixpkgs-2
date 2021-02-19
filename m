From: "rastertail" <rastertail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on RISC-V
Date: Fri, 19 Feb 2021 20:03:59 +0000
Message-ID: <101651.c782309525@nixpkgs.nixlore.dev>
In-Reply-To: <101651@nixpkgs.nixlore.dev>
References: <101651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101651#issuecomment-782309525
X-GitHub-Login: rastertail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a bit of progress on my end, but I am still running into tons of issues. My goal is to build a minimal U-Boot compatible root filesystem image for RISC-V. Note that full native compilation is *not* one of my goals. Here's what I have run into so far:

* Tries to build qemu for RISC-V (that is, RISC-V is the host CPU) which fails since numactl is unsupported on RISC-V. I tried enabling `allowUnsupportedSystem` but that does not seem like the right route to go.
* Tries to build kexec-tools for RISC-V which absolutely does not work (cdf9a78a3ebb535fa6ba88fce88c655776d2474f seems to try to fix this?)
* Pipewire is included in the system path for some unknown reason, and I definitely do not want it.

[Here](https://gist.github.com/rytone/336b689683d483803edef67f2b469874) is the configuration.nix I am using, and I am building it using the command `nix-build ./nixpkgs/nixos/default.nix -A config.system.build.qcow2 -I nixos-config=$PWD/configuration.nix`.
