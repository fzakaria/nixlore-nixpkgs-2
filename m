From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Placeholder "out"/passAsFile issue
Date: Mon, 23 Aug 2021 11:24:29 +0000
Message-ID: <135438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135438
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since nixpkgs 20.05, I can't build `neovim` on Ubuntu (18.04) with multi-user nix. Looking at the [derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix#L45-L46) closer I suspect the hash that `placeholder "out"` outputs which is meant to get replaced by the nix store path doesn't get replaced as it should.
```
➜ nix-build -I https://nixos.org/channels/nixos-21.05/nixexprs.tar.xz -E "(import <nixpkgs> {}).neovim"
these derivations will be built:
/nix/store/gaiqwdjxdryfk00kfvhmi9gf51j6cjh6-neovim-0.4.4.drv
building '/nix/store/gaiqwdjxdryfk00kfvhmi9gf51j6cjh6-neovim-0.4.4.drv'...
Generating remote plugin manifest
mkdir: cannot create directory '/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9': Permission denied
builder for '/nix/store/gaiqwdjxdryfk00kfvhmi9gf51j6cjh6-neovim-0.4.4.drv' failed with exit code 1
error: build of '/nix/store/gaiqwdjxdryfk00kfvhmi9gf51j6cjh6-neovim-0.4.4.drv' failed
```
I have tested this on Ubuntu (20.04 ) without multi-user nix and it builds just fine. I don't know if it's a Ubuntu 18.04 or a multi-user nix issue.

### Steps To Reproduce

1. Use multi-user nix (on Ubuntu 18.04)
2. Attempt to build `neovim` from `NixOS 21.05`: `nix-build -I https://nixos.org/channels/nixos-21.05/nixexprs.tar.xz -E "(import <nixpkgs> {}).neovim"`

### Expected behavior

I expect it to build properly:
```bash
❯ nix-build -I https://nixos.org/channels/nixos-21.05/nixexprs.tar.xz -E "(import <nixpkgs> {}).neovim"
/nix/store/ykq21h7w2cijcky9l98anv28ji6ppg21-neovim-0.4.4
```
### Additional context

I have managed to reduce the bug to a simple derivation that doesn't involve `neovim`:

On Ubuntu 20.04 (single user nix):
```bash
❯ cat $(nix-build -E 'with (import <nixpkgs> {}); stdenv.mkDerivation { name = "test"; buildCommand = "echo ${placeholder "out"} > $out"; passAsFile = "buildCommand"; }')
/nix/store/7bycbkw128kh08k0lvnrz6im75310lyp-test
```
On Ubuntu 18.04 (multi user nix):
```bash
➜ cat $(nix-build -E 'with (import <nixpkgs> {}); stdenv.mkDerivation { name = "test"; buildCommand = "echo ${placeholder "out"} > $out"; passAsFile = "buildCommand"; }')
/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9
```
### Metadata

On Ubuntu 20.04 (single user nix):
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-80-generic, Ubuntu, 20.04.3 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.15`
 - channels(basile): `"home-manager-21.05, nixos-21.05.2549.a1007637cea, nixpkgs-21.05, nixpkgs-unstable-21.11pre309670.253aecf69ed"`
 - nixpkgs: `/home/basile/.nix-defexpr/channels/nixpkgs`
 ```
 On Ubuntu 18.04 (multi-user nix):
 ```bash
 ➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-142-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.15`
 - channels(niall): `"19.03.tar.gz"`
 - channels(aiken): `"nixpkgs-20.09.4132.52090c613ad"`
 - channels(basile): `"home-manager-21.05, nixos-21.05.2549.a1007637cea, nixos-19.09-19.09.2522.75f4ba05c63, nixos-20.09-20.09.4393.068984c00e0, nixos-21.05-21.05, nixpkgs-21.05, nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - channels(root): `"home-manager-21.05, nixos-21.05.2549.a1007637cea, nixos-19.09-19.09.2522.75f4ba05c63, nixos-20.09-20.09.4393.068984c00e0, nixos-21.05-21.05.2549.a1007637cea, nixpkgs-21.05, nixpkgs-unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/home/basile/.nix-defexpr/channels/nixpkgs`
```
On CentOS (multi-user nix) it seems to work just fine:
```bash
faye in ~
➜ cat $(nix-build -E 'with (import <nixpkgs> {}); stdenv.mkDerivation { name = "test"; buildCommand = "echo ${placeholder "out"} > $out"; passAsFile = "buildCommand"; }')
these derivations will be built:
  /nix/store/h05sv5g5zafgi3iszj3k6wdw0mjl0j2y-test.drv
building '/nix/store/h05sv5g5zafgi3iszj3k6wdw0mjl0j2y-test.drv'...
/nix/store/kfbippr6hwpib0n074sq57p7z77l27nq-test

faye in ~
➜ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q2dv3cp22zfnl4mspxpbqbdf82rk3kf0-nix-info
copying path '/nix/store/q2dv3cp22zfnl4mspxpbqbdf82rk3kf0-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.0-147.el8.x86_64, CentOS Linux, 8 (Core)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.3793.cce26cd83d2, nixpkgs-20.09.3793.cce26cd83d2, nixpkgs-unstable-21.05pre282432.311ceed827f"`
 - channels(basile): `"home-manager-20.09, nixos-20.09.3793.cce26cd83d2, nixpkgs-20.09.3793.cce26cd83d2, nixpkgs-unstable-21.05pre282432.311ceed827f"`
 - nixpkgs: `/home/basile/.nix-defexpr/channels/nixpkgs`
 ```
So maybe it's just an Ubuntu 18.04 issue?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135438
