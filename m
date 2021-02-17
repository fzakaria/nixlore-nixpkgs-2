From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPackages.ena: 2.3.0 -> 2.4.1
Date: Wed, 17 Feb 2021 04:54:24 +0000
Message-ID: <113365.c780297884@nixpkgs.nixlore.dev>
In-Reply-To: <113365@nixpkgs.nixlore.dev>
References: <113365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113365#issuecomment-780297884
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113365` at 6fdd40a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.ena
- linuxPackages_hardkernel_4_14.ena
- linuxPackages_hardkernel_latest.ena
- linuxPackages_latest-libre.ena

  1 package failed to build:

- linuxPackages_4_4.ena <https://gist.github.com/98cc287d54306ea7507dbc8d55fd41d9>

  14 packages built:

- linuxPackages.ena <https://gist.github.com/25405f2f257ed58deb728d56f48db8a0> (linuxPackages_5_4.ena)
- linuxPackages_4_14.ena <https://gist.github.com/9b298e2621825bc17b756ac1d984f913>
- linuxPackages_4_19.ena <https://gist.github.com/4b2e26c846b38fc52e5a2d642faa872f>
- linuxPackages_4_9.ena <https://gist.github.com/4564fdf47ae7313ad8ec80ebc61a47f0>
- linuxPackages_5_10.ena <https://gist.github.com/68fd6289927231d44842479cb8171642> (linuxPackages_latest.ena)
- linuxPackages_hardened.ena <https://gist.github.com/781713130171f844079bb65ffadf82bf>
- linuxPackages_latest_hardened.ena <https://gist.github.com/c220c499976a2c22f53ee18ba8c21bd5>
- linuxPackages_latest_xen_dom0.ena <https://gist.github.com/b5b065dab0d71d50062e4050c7e94455>
- linuxPackages_latest_xen_dom0_hardened.ena <https://gist.github.com/693caf928edf893d198ac7ba03f474a7>
- linuxPackages_lqx.ena <https://gist.github.com/c3335b4dfeb1ae32e950aacc303569e6>
- linuxPackages_testing_bcachefs.ena <https://gist.github.com/67ae1fdcdc93a4df4e91242ffd028b59>
- linuxPackages_xen_dom0.ena <https://gist.github.com/d8064ed78ea8f75fc8d91bf794c5a65e>
- linuxPackages_xen_dom0_hardened.ena <https://gist.github.com/061058ffa95f356a45c9148485831b71>
- linuxPackages_zen.ena <https://gist.github.com/d1981076a2bf65d149be32836477bddd>

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/os-specific/linux/ena/default.nix:21:3:
```
   |
21 |   configurePhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/ena/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/ena/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
