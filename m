From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove usePredictableInterfaceNames=false from qemu-vm.nix
Date: Wed, 04 Oct 2023 15:19:52 +0000
Message-ID: <259012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259012
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to run my NixOS configuration with _build-vm_ while using ``usePredictableInterfaceNames=true`` (the default).
But usePredictableInterfaceNames is set in
https://github.com/NixOS/nixpkgs/blob/fc66242d50cf5a4cc221b0a9a7bb4e03242ef58c/nixos/modules/virtualisation/qemu-vm.nix#L1241

### Expected behavior
The vm should use predictable names. For the first virtio interface this seems to be ens3.
Generally I expect that qemu-vm.nix overrides the least amount of module options to be able to run under qemu.

### Additional context
The line was added wit commit https://github.com/NixOS/nixpkgs/commit/e7ab051cda36caefee79209be32d3f298ee0e6a4 mentioning a problem with the test runs. If these issues still exist, they should already be prevented from the setting in
https://github.com/NixOS/nixpkgs/blob/fc66242d50cf5a4cc221b0a9a7bb4e03242ef58c/nixos/modules/testing/test-instrumentation.nix#L140
which runs the tests with ``usePredictableInterfaceNames=false`` without affecting _build-vm_. I briefly checked it by running the openssh test with the line in qemu-vm.nix commented out.

### Notify maintainers
@edolstra 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55-1-lts, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/xxxx/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259012
