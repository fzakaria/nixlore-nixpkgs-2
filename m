From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bpftrace: 0.11.4 -> 0.12.0
Date: Fri, 02 Apr 2021 20:40:12 +0000
Message-ID: <118335.c812702774@nixpkgs.nixlore.dev>
In-Reply-To: <118335@nixpkgs.nixlore.dev>
References: <118335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118335#issuecomment-812702774
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118335` at fb1a5d09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- linuxPackages-libre.bpftrace
- linuxPackages_hardkernel_4_14.bpftrace
- linuxPackages_hardkernel_latest.bpftrace
- linuxPackages_latest-libre.bpftrace

  16 packages built successfully:

- linuxPackages.bpftrace (linuxPackages_5_10.bpftrace)
- linuxPackages_4_14.bpftrace
- linuxPackages_4_19.bpftrace
- linuxPackages_4_4.bpftrace
- linuxPackages_4_9.bpftrace
- linuxPackages_5_11.bpftrace (linuxPackages_latest.bpftrace)
- linuxPackages_5_4.bpftrace
- linuxPackages_hardened.bpftrace
- linuxPackages_latest_hardened.bpftrace
- linuxPackages_latest_xen_dom0.bpftrace
- linuxPackages_latest_xen_dom0_hardened.bpftrace
- linuxPackages_lqx.bpftrace
- linuxPackages_testing_bcachefs.bpftrace
- linuxPackages_xen_dom0.bpftrace
- linuxPackages_xen_dom0_hardened.bpftrace
- linuxPackages_zen.bpftrace

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/os-specific/linux/bpftrace/default.nix:31:3:
```
   |
31 |   patchPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/os-specific/linux/bpftrace/default.nix:18:3:
```
   |
18 |   buildInputs = with llvmPackages;
   |   ^
```
