From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup does not work when installed through `environment.systemPackages`
Date: Thu, 01 Oct 2020 16:27:33 +0000
Message-ID: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After installing rustup via systemPackages (in NixOS), the binaries downloaded by rustup do not work.

**To Reproduce**
Steps to reproduce the behavior:
1. In `/etc/nixos/configuration.nix` add `rustup` to `environment.systemPackages`
2. `sudo nixos-rebuild switch`
3. `rm -r ~/.rustup`
4. `rustup update nightly`
5. `rustc --version`

**Expected behavior**

`rustup` should download the rustc binaries and they should work without issue.

**Actual behavior**
```
$ rustup update nightly
info: syncing channel updates for 'nightly-x86_64-unknown-linux-gnu'
info: latest update on 2020-10-01, rust version 1.48.0-nightly (ef663a8a4 2020-09-30)
info: downloading component 'cargo'
info: downloading component 'clippy'
info: downloading component 'rust-docs'
info: downloading component 'rust-std'
info: downloading component 'rustc'
info: downloading component 'rustfmt'
info: installing component 'cargo'
info: installing component 'clippy'
info: installing component 'rust-docs'
info: installing component 'rust-std'
 21.8 MiB /  21.8 MiB (100 %)  14.4 MiB/s in  1s ETA:  0s
info: installing component 'rustc'
 54.8 MiB /  54.8 MiB (100 %)  15.3 MiB/s in  3s ETA:  0s
info: installing component 'rustfmt'

  nightly-x86_64-unknown-linux-gnu installed - (error reading rustc version)

info: default toolchain set to 'nightly-x86_64-unknown-linux-gnu'

$ rustc --version
/home/munksgaard/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin/rustc: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory
```
**Additional context**

Everything works fine if I enter a `nix-shell -p rustup` environment: Both downloading and running rustc.

**Notify maintainers**

@Mic92

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 21.03pre244416.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244416.daaa0e33505"`
 - channels(munksgaard): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: rustup
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99301
