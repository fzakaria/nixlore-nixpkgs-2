From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zen kernels have their features disabled via kernel config
Date: Thu, 06 Jul 2023 23:28:21 +0000
Message-ID: <241986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241986
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I see that the custom CPU scheduler, zen's main feature is disabled:
```
   zgrep CONFIG_SCHED_ALT /proc/config.gz
# CONFIG_SCHED_ALT is not set
```
This raises a question: does nixpkgs' zen actually differs from the default kernel or nixpkgs disables all the customizations by applying the same config as to the default kernel?

Moreover, nixpkgs provides the -lqx variant with the same config but the main difference between -zen and -lqx variants is the config: liquorix provides a pre-defined config with its Debian/Arch packages and when I see lqx in the repos, I expect nixpkgs to use it as well as there's no source code difference. The -lqx variant seem to be poorly maintained in nixpkgs in general, it lags behind -zen variant (6.4.1 vs 6.3.11 in current nixos-unstable).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `zgrep CONFIG_SCHED_ALT /proc/config.gz`

### Expected behavior
-zen should have its features enabled more or less, the -lqx variant MUST use [the upstream config](https://github.com/damentz/liquorix-package/blob/6.4/master/linux-liquorix/debian/config/kernelarch-x86/config-arch-64) (and probably be available only for x86_64). See the [AUR -lqx package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=linux-lqx#n152) for example. Would be nice to have variants with different schedulers like the AUR package allows, preferably pre-built on Hydra (well, I don't have a powerful enough hardware to build kernels).

### Notify maintainers
@TredwellGit @Ma27 @NeQuissimus @alyssais

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.4-zen1, NixOS, 23.11 (Tapir), 23.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - nixpkgs: `/etc/static/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241986
