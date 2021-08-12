From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Thu, 12 Aug 2021 10:27:42 +0000
Message-ID: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Edit:
Wow this is much more complicated (to reproduce). Will probably have to open a bug in QEMU or something.

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Create a QEMU VM with CPU model host-passthru on a Ryzen host
1. In the VM: `nix-build "<nixpkgs>" -A bash --system i686-linux`
2. In the VM: `result/bin/bash`
3. If it segfaulted: yay, you reproduced it, if not: close the shell, goto step 2

### Expected behavior

It should work reliably on all i686 and x86_64 CPUs

### Additional context

I found this while building robotnix: https://github.com/danielfullmer/robotnix/issues/109
It builds something like this:
```
with import <nixpkgs> {};

buildFHSUserEnv {
  name = "chromium-fhs";
  multiPkgs = pkgs: with pkgs; [
    libgcc
  ];
}
```
Which will fail on my systems, because the bash used by i686 stdenv in the libgcc build segfaults:
```
builder for '/nix/store/6d4sagmni5znazlis98vif102s2mxm2r-stdenv-linux.drv' failed due to signal 11 (Segmentation fault)
cannot build derivation '/nix/store/kpaa8jvydclzxbhr8n07a5wq6fbc2kls-libgcc-10.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zm1bvxshp6wmc5983wzfyrhs5ahwnnay-chromium-fhs-usr-multi.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/36pbxikhh8x9p5sp10pzhcbvp4rs4csl-chromium-fhs-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhkxy0617kl2rcndwv79gaax2swgfgig-chromium-fhs-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c2cf73glh6vcqlbg0jgfvv07gzi9qx06-chromium-fhs.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c2cf73glh6vcqlbg0jgfvv07gzi9qx06-chromium-fhs.drv' failed
```### Notify maintainers

@peti @dtzWill

### Metadata

nixpkgs 9924d9231d07d8610b866b9011cf1d02fd4df616
AMD Ryzen 9 3950X

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bash
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133608
