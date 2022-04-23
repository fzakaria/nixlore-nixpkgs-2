From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 23 Apr 2022 17:25:20 +0000
Message-ID: <169966.c1107538356@nixpkgs.nixlore.dev>
In-Reply-To: <169966@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1107538356
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 169966` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- linuxKernel.packages.hardkernel_4_14.vmware
- linuxKernel.packages.linux_4_14_hardened.vmware
- linuxKernel.packages.linux_4_19_hardened.vmware
- linuxKernel.packages.linux_5_4_hardened.vmware
- linuxPackages_4_14_hardened.vmware
- linuxPackages_4_19_hardened.vmware
- linuxPackages_5_4_hardened.vmware
- linuxPackages_hardkernel_latest.vmware

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  9 packages failed to build:

- linuxKernel.packages.linux_5_16.vmware
- linuxPackages_latest.vmware (linuxKernel.packages.linux_5_17.vmware)
- linuxKernel.packages.linux_5_4.vmware
- linuxPackages_latest-libre.vmware (linuxKernel.packages.linux_latest_libre.vmware)
- linuxPackages-libre.vmware (linuxKernel.packages.linux_libre.vmware)
- linuxPackages_testing_bcachefs.vmware (linuxKernel.packages.linux_testing_bcachefs.vmware)
- linuxPackages_xanmod_latest.vmware (linuxKernel.packages.linux_xanmod_latest.vmware)
- linuxPackages_zen.vmware (linuxKernel.packages.linux_zen.vmware)
- vmware-workstation

  9 packages built:

- linuxKernel.packages.linux_4_14.vmware
- linuxKernel.packages.linux_4_19.vmware
- linuxKernel.packages.linux_4_9.vmware
- linuxKernel.packages.linux_5_10.vmware
- linuxPackages_5_10_hardened.vmware (linuxKernel.packages.linux_5_10_hardened.vmware)
- linuxPackages.vmware (linuxKernel.packages.linux_5_15.vmware)
- linuxPackages_hardened.vmware (linuxPackages_5_15_hardened.vmware)
- linuxPackages_lqx.vmware (linuxKernel.packages.linux_lqx.vmware)
- linuxPackages_xanmod.vmware (linuxKernel.packages.linux_xanmod.vmware)

I'm getting this:
```
error: Function called without required argument "lzma" at /home/bjorn/.cache/nixpkgs-review/pr-169966-1/nixpkgs/pkgs/applications/virtualization/vmware-workstation/default.nix:2, did you mean "lima", "czmq" or "emma"?
(use '--show-trace' to show detailed location information)
```
The only explicit `lzma` on nixpkgs is `haskellPackages.lzma`. There is also `xz`.
