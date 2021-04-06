From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackage.stack ghci linking fails with missing symbol _dl_fatal_printf
Date: Tue, 06 Apr 2021 21:06:43 +0000
Message-ID: <118693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118693
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I create a minimal nix-shell with just haskellPackage.stack in it in a completely fresh ubuntu and try to run `stack ghci` (i.e. start a haskell repl) and it fails with
```
GHCi, version 8.10.4: https://www.haskell.org/ghc/  :? for help
<command line>: /nix/store/0qrayfgw779phhbasnrynvyakpczwdkb-glibc-2.32-39/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
```
**To Reproduce**
Steps to reproduce the behavior:

    nix-shell -p haskellPackages.stack --pure --command "stack ghci"`

outputs
```
Configuring GHCi with the following packages:
GHCi, version 8.10.4: https://www.haskell.org/ghc/  :? for help
<command line>: /nix/store/0qrayfgw779phhbasnrynvyakpczwdkb-glibc-2.32-39/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
```
**Expected behavior**

I expect a prompt that says `Prelude>` but instead the command fails with the above error message.

**Additional context**

It worked when I cloned this repository and checked out the tag `20.09`.

I'm trying this out in a fresh Docker instance built with these commands
```
# docker run --rm --name ubuntu -ti ubuntu

apt update; apt install -y  curl xz-utils sudo
echo '%sudo ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers
adduser --gecos "" --disabled-password  --ingroup sudo user
su -l user

sh <(curl -L https://nixos.org/nix/install)
exec bash -l
# this fails
nix-shell -p haskellPackages.stack --pure --command "stack ghci"

sudo apt install -y git
git clone -b 20.09 --depth 1 https://github.com/NixOS/nixpkgs.git
echo > test.nix 'with (import ./nixpkgs {}).pkgs; stdenv.mkDerivation {name="env";buildInputs=[haskellPackages.stack];}'
# this works
nix-shell test.nix --pure --command "stack ghci"
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
user@2d25eec20f8d:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-53-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(user): `"nixpkgs-21.05pre280420.bc0144e5c9b"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:  haskellPackages.stack
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118693
