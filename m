From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: 0.12.0 -> 0.12.1
Date: Sun, 09 May 2021 13:22:57 +0000
Message-ID: <122326.c835807395@nixpkgs.nixlore.dev>
In-Reply-To: <122326@nixpkgs.nixlore.dev>
References: <122326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122326#issuecomment-835807395
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122326` at 61e0000f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.bpftrace
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_latest-libre.bpftrace

  13 packages built successfully:

- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages_4_14.bpftrace
- linuxPackages_4_19.bpftrace
- linuxPackages_4_4.bpftrace
- linuxPackages_4_9.bpftrace
- linuxPackages_5_11.bpftrace (linuxPackages_latest.bpftrace)
- linuxPackages_5_4.bpftrace
- linuxPackages_hardened.bpftrace
- linuxPackages_latest_hardened.bpftrace
- linuxPackages_lqx.bpftrace
- linuxPackages_testing_bcachefs.bpftrace
- linuxPackages_xanmod.bpftrace
- linuxPackages_zen.bpftrace

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/bpftrace/default.nix:18:3:
```
   |
18 |   buildInputs = with llvmPackages;
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/os-specific/linux/bpftrace/default.nix:31:3:
```
   |
31 |   patchPhase = ''
   |   ^
```
