From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcamoid: 8.7.1 -> 8.8.0
Date: Sat, 20 Feb 2021 14:04:28 +0000
Message-ID: <113779.c782674828@nixpkgs.nixlore.dev>
In-Reply-To: <113779@nixpkgs.nixlore.dev>
References: <113779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113779#issuecomment-782674828
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113779` at 090ae86a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.akvcam
- linuxPackages_hardkernel_4_14.akvcam
- linuxPackages_hardkernel_latest.akvcam
- linuxPackages_latest-libre.akvcam

  2 packages failed to build:

- linuxPackages_5_11.akvcam <https://gist.github.com/c2abcff1ef8d6912852bc51a1b973fb1> (linuxPackages_latest.akvcam)
- linuxPackages_latest_xen_dom0.akvcam <https://gist.github.com/60215a685d620bfe5c4715e9f3ac4df6>

  15 packages built:

- linuxPackages.akvcam <https://gist.github.com/ced2797dc4cb7c0ac1bf5569273aa848> (linuxPackages_5_4.akvcam)
- linuxPackages_4_14.akvcam <https://gist.github.com/a4193257329f43d6569d27f9ef9085cd>
- linuxPackages_4_19.akvcam <https://gist.github.com/836a6bfdc19a6d6daa370fecc6c7d4d6>
- linuxPackages_4_4.akvcam <https://gist.github.com/dc15124671a704e1a5fdba82d389bab6>
- linuxPackages_4_9.akvcam <https://gist.github.com/39948ca4c22b77dfad611b6636adb20d>
- linuxPackages_5_10.akvcam <https://gist.github.com/102b102a3474d0444a73f7b1ec0bd87f>
- linuxPackages_hardened.akvcam <https://gist.github.com/77e255ee31e8af8923b4bf63c4c18bcb>
- linuxPackages_latest_hardened.akvcam <https://gist.github.com/c1475c802c43b90006439298d5885be2>
- linuxPackages_latest_xen_dom0_hardened.akvcam <https://gist.github.com/28581160d14b8a80fe18f6b1294e8a6f>
- linuxPackages_lqx.akvcam <https://gist.github.com/b830afe7c9dbe6e3c50e0578a4d39e7a>
- linuxPackages_testing_bcachefs.akvcam <https://gist.github.com/53c89f03ac656642c9beeb1a01e587fe>
- linuxPackages_xen_dom0.akvcam <https://gist.github.com/15f00eaa4659a96d757f469b1abe2c55>
- linuxPackages_xen_dom0_hardened.akvcam <https://gist.github.com/c04c212ffdf7a11572338ec1e6bdf16e>
- linuxPackages_zen.akvcam <https://gist.github.com/ca20cb2d4d8816f353785f37693607e3>
- webcamoid <https://gist.github.com/4f4a7fa1b81ef3b545c6d2cf4e6cbf01>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/akvcam/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/akvcam/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
