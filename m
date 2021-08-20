From: "pyle" <pyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Fri, 20 Aug 2021 13:02:05 +0000
Message-ID: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

x86_64 packages are built and attempted to be installed when targeting an `aarch64-linux` machine.

Example:
 `nixos-rebuild build --target-host r2 --flake .#r2`
Error:
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/b1kxbl7araqsqhfbd5m77vf41kiab6gh-append-initrd-secrets.drv', but I am a 'aarch64-linux' with features {benchmark, big-parallel, gccarch-armv8-a, kvm, nixos-test}
```
I'm new to NixOS, but im guessing that because we're grabbing architecture from the local system this is why this behaviour is happening?

ex. [nixSystem()](https://github.com/NixOS/nixpkgs/blob/bd21f646da8ba60adf8fc36be177ea1ff566ecb3/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L381) is defined via local invocation of `uname -a` and then used a few lines later when defining `nixStorePath`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have nixosConfiguration that can be built on aarch64 e.g. I've copied this flake to the device and can run `nixos-rebuild switch --flake '.#'` without any issue regarding architecture.
2. `nixos-rebuild build --target-host <my_aarch64_target_host> --flake .#targetHostNameThatIsAarch64`
3. Observe error about the packages requiring x86 but being aarch64 (above).

### Expected behavior

nixos-rebuild builds/switches using the correct architecture of the target-host.

### Additional context

From what I can work out we can't pass args like `--argstr system aarch64-linux` to nixos-rebuild as we're likely assuming same architecture.

### Notify maintainers

@chvp

### Metadata

Machine invoking `nixos-rebuild --target-host`
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.20210710.9376bf7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(pyle): `""`
 - channels(root): `"nixos-21.05.2362.b09c989b82f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
 ```
--target-host in question
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.05.20210710.9376bf7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05.2501.94c989365d5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos-rebuild
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134952
