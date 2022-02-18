From: "kfajdsl" <kfajdsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git: Bad configuration option: gssapikexalgorithms (on Fedora)
Date: Fri, 18 Feb 2022 00:13:36 +0000
Message-ID: <160527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160527
X-GitHub-Login: kfajdsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On Fedora 35, the `nixpkgs` git fails trying to clone git repositories with SSH with the following error:
```
/etc/crypto-policies/back-ends/openssh.config: line 3: Bad configuration option: gssapikexalgorithms
/etc/crypto-policies/back-ends/openssh.config: terminating, 1 bad configuration options
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```
The config line in question (in `/etc/crypto-policies/back-ends/openssh.config`):
```
GSSAPIKexAlgorithms gss-curve25519-sha256-,gss-nistp256-sha256-,gss-group14-sha256-,gss-group16-sha512-
```
This is a Fedora default (I believe). When this line is commented out, `git clone git@gitlab.com:my_org/my_repo.git` works as expected. The git packaged in the Fedora repos works without the line commented out.

p.s.
I found this issue when trying to use [vcstool](https://search.nixos.org/packages?channel=unstable&show=vcstool&from=0&size=50&sort=relevance&type=packages&query=vcstool) from nix (inside `nix develop`). vcstool from the Fedora repos works fine. As a workaround, I've commented out vcstool from my `nativeBuildInputs` and am using my system vcstool.

p.p.s
Somewhat interesting behavior:
If git is in my `flake.nix` (`which git` returns a `/nix/store` path), my system vcstool also breaks. The nixpkgs vcstool doesn't work regardless.
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix on Fedora 35
2. `nix-shell '<nixpkgs>' -p git`
3. `git clone git@gitlab.com/my_org/my_repo.git`

### Expected behavior
The repository is successfully cloned.

### Notify maintainers
@primeos
@wmertens
@globin

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8-200.fc35.x86_64, Fedora Linux, 35 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(sahan): `"nixgl, nixpkgs-22.05pre350399.a529f0c125a"`
 - nixpkgs: `/home/sahan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160527
