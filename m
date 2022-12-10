From: "harryprayiv" <harryprayiv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-live-desktop: fix build
Date: Sat, 10 Dec 2022 18:35:39 +0000
Message-ID: <205193.c1345357485@nixpkgs.nixlore.dev>
In-Reply-To: <205193@nixpkgs.nixlore.dev>
References: <205193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205193#issuecomment-1345357485
X-GitHub-Login: harryprayiv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks my configuration still.  

`error: 1 dependencies of derivation '/nix/store/ppj81b67wl3i66jrjp6slv5iiwslmxsi-ledger-live-desktop-2.50.0-usr-target.drv' failed to build
error: 1 dependencies of derivation '/nix/store/599dzyp8rg9mjczn7x11a8xmpz9m2hki-ledger-live-desktop-2.50.0-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cjs6azkzcdwplkjifw5bk9h7zy7ad4x1-ledger-live-desktop-2.50.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ykn56rncv12afd5frk1as1vfz8q72h05-ledger-live-desktop-2.50.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8fhbndm8pxf7jxpqbbs9m37jj2494125-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wy5w41cgvr1sh20yi298nqg8s4vnbm1r-ledger-live-desktop-2.50.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kz6l1w4ha5fmgqrkg3gp2iqx2ac1gcp5-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k5bamvhf9mwvgj0dw4dn309iwxzga0sr-home-manager-generation.drv' failed to build`

ansd here's the relevant log:

`applying patch /nix/store/krabvdhsf0461lrw1yzmy8na8wmqrwc7-0012-add-rootprefix-to-lookup-dir-paths.patch
patching file src/basic/def.h
applying patch /nix/store/i8qy44l1l4qbcm2hvvzqm7bnkvf1fmp3-0013-systemd-shutdown-execute-scripts-in-etc-systemd-syst.patch
patching file src/shutdown/shutdown.c
applying patch /nix/store/61ksv4hsyi90fb9hm36qcs9qgg06ya9k-0014-systemd-sleep-execute-scripts-in-etc-systemd-system-.patch
patching file src/sleep/sleep.c
applying patch /nix/store/k8g0nxvldy3h1xjyz3mf8ywsgjkslqk6-0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
patching file src/basic/path-util.h
applying patch /nix/store/6cpcq20riypmwr79vwj1rxsg3rjv69hm-0016-pkg-config-derive-prefix-from-prefix.patch
patching file src/core/systemd.pc.in
applying patch /nix/store/svhjykyn1vr61g611gb4g51fx1xyp3i2-0017-inherit-systemd-environment-when-calling-generators.patch
patching file src/core/manager.c
applying patch /nix/store/2kyl5mm7m2d24rgdi5vfp611ycv1h1w7-0018-core-don-t-taint-on-unmerged-usr.patch
patching file src/core/manager.c
applying patch /nix/store/mfnlm8xvf12c11fnpn6gkk5ikqik3fcw-systemd.patch
patching file src/libsystemd/sd-device/device-monitor.c
Hunk #1 FAILED at 445.
1 out of 1 hunk FAILED -- saving rejects to file src/libsystemd/sd-device/device-monitor.c.rej
~`


and my whole system (which automatically does a nix flake update at the beginning of each build) successfully builds when I comment ledger-live-desktop out of my home.nix file.
