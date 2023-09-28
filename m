From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Thu, 28 Sep 2023 16:30:57 +0000
Message-ID: <257755.c1739656092@nixpkgs.nixlore.dev>
In-Reply-To: <257755@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#issuecomment-1739656092
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside: how does one overlay the kernel modules? I’ve used commit as an overlay for `zfs` in Nixpkgs, but ran into issues compiling the kernel which is pulling in a version from the original Nixpkgs. I tried `pkgs.linuxPackages_x.extend (final: prev: { zfs = pkgs.zfs; })` in `configuration.nix`. This built, but that followed up with `extraModulePackages` missing `zfs`. Added, `zfs` but then got *this* error:

```
error: builder for '/nix/store/bhifa6fz4m2j7sgcifhzjb4dw2d1bsf5-linux-6.5.5-modules-shrunk.drv' failed with exit code 1;
       last 10 log lines:
       >   copying dependency: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/drivers/gpu/drm/amd/amdgpu/amdgpu.ko.xz
       > root module: kvm-amd
       >   copying dependency: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/virt/lib/irqbypass.ko.xz
       >   copying dependency: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/arch/x86/kvm/kvm.ko.xz
       >   dependency already copied: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/drivers/base/firmware_loader/firmware_class.ko.xz
       >   dependency already copied: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/drivers/char/hw_random/rng-core.ko.xz
       >   copying dependency: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/drivers/crypto/ccp/ccp.ko.xz
       >   copying dependency: /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5/kernel/arch/x86/kvm/kvm-amd.ko.xz
       > root module: zfs
       > modprobe: FATAL: Module zfs not found in directory /nix/store/q244lms4jggjab57mlvsgncdqmg5lgrh-linux-6.5.5-modules/lib/modules/6.5.5
       For full logs, run 'nix log /nix/store/bhifa6fz4m2j7sgcifhzjb4dw2d1bsf5-linux-6.5.5-modules-shrunk.drv'.
```
