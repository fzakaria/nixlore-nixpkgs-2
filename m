From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8192eu: 20200620 -> 20210403, mark as broken for aarch64
Date: Sun, 09 May 2021 05:58:24 +0000
Message-ID: <122303.c835700586@nixpkgs.nixlore.dev>
In-Reply-To: <122303@nixpkgs.nixlore.dev>
References: <122303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122303#issuecomment-835700586
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122303` at 7c70f54f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- linuxPackages-libre.rtl8192eu
- linuxPackages_hardkernel_4_14.rtl8192eu
- linuxPackages_hardkernel_latest.rtl8192eu
- linuxPackages_latest-libre.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_xanmod.rtl8192eu

  11 packages failed to build:

- linuxPackages.rtl8192eu <https://gist.github.com/fa3cb5ffdf551e18bf96f8a3f53e0b67> (linuxPackages_5_10.rtl8192eu)
- linuxPackages_4_14.rtl8192eu <https://gist.github.com/27f5ddd629008a11f0073edd4fd09e13>
- linuxPackages_4_19.rtl8192eu <https://gist.github.com/24a15f400f79bd5a429589c5f42a0223>
- linuxPackages_4_4.rtl8192eu <https://gist.github.com/c9f323cb24641368cb2d09d7305d2309>
- linuxPackages_4_9.rtl8192eu <https://gist.github.com/33dbccab99fd5648384e46b2595fc4a8>
- linuxPackages_5_11.rtl8192eu <https://gist.github.com/5baf3e5054f4f6c546042b72e7b90f91> (linuxPackages_latest.rtl8192eu)
- linuxPackages_5_4.rtl8192eu <https://gist.github.com/c43b8afe498b40527d2876f32a735d26>
- linuxPackages_hardened.rtl8192eu <https://gist.github.com/ca17af1bc83cc8d0f1b2b49a8bc47cda>
- linuxPackages_latest_hardened.rtl8192eu <https://gist.github.com/b71d7b089f3ea14d3bf101756f3fc0cb>
- linuxPackages_lqx.rtl8192eu <https://gist.github.com/9251a672d445bdb4cef44ff5a5747aa2>
- linuxPackages_zen.rtl8192eu <https://gist.github.com/2c13e29a0be4c6d926af3c146c98d85f>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122303` at 7c70f54f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.rtl8192eu
- linuxPackages_hardkernel_4_14.rtl8192eu
- linuxPackages_hardkernel_latest.rtl8192eu
- linuxPackages_latest-libre.rtl8192eu

  13 packages built successfully:

- linuxPackages.rtl8192eu (linuxPackages_5_10.rtl8192eu)
- linuxPackages_4_14.rtl8192eu
- linuxPackages_4_19.rtl8192eu
- linuxPackages_4_4.rtl8192eu
- linuxPackages_4_9.rtl8192eu
- linuxPackages_5_11.rtl8192eu (linuxPackages_latest.rtl8192eu)
- linuxPackages_5_4.rtl8192eu
- linuxPackages_hardened.rtl8192eu
- linuxPackages_latest_hardened.rtl8192eu
- linuxPackages_lqx.rtl8192eu
- linuxPackages_testing_bcachefs.rtl8192eu
- linuxPackages_xanmod.rtl8192eu
- linuxPackages_zen.rtl8192eu

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/rtl8192eu/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bc is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/rtl8192eu/default.nix:22:3:
```
   |
22 |   buildInputs = [ bc ];
   |   ^
```
