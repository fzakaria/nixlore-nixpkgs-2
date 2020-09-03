From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unpack-bootstrap-tools.sh fails with exit code 127 because of dos line endings
Date: Thu, 03 Sep 2020 19:12:13 +0000
Message-ID: <97040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97040
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

For some reason the script unpack-bootstrap-tools.sh has dos-line endings, which leads to an error durring the execution:

```
building '/nix/store/fivgcnmgkdpvkr61dncgfdk75867q1n5-bootstrap-tools.drv'...
Unpacking the bootstrap tools...
: not found7jsza0rlsp22fvjwybz13i89f1h0n2q9-unpack-bootstrap-tools.sh: line 5:
builder for '/nix/store/fivgcnmgkdpvkr61dncgfdk75867q1n5-bootstrap-tools.drv' failed with exit code 127
cannot build derivation '/nix/store/x054k67b58dyv6hsxpy5czlxl03b0fn8-acl-2.2.53.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/inji7vfc41l5s0scihc748cb81mxa10c-attr-2.4.48.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1jcghvb4kwp330nkdb5swmxwjpfs2vjk-bash-4.4-p23.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1jcghvb4kwp330nkdb5swmxwjpfs2vjk-bash-4.4-p23.drv', '/nix/store/qzfkz6ivplvr1kgidgkn0vl0fiangfsa-bash-interactive-4.4-p23.drv', '/nix/store/yn81f81c40zgximgnvl9yszwr7xvzwbs-stdenv-linux.drv' failed
```

**To Reproduce**
Im not sure, whether I will be able to provide reconstruction information. The things which reliable leads to this error on my system are the following:
1. clone nixpkgs from github
2. try to install a package with the repo as nixpkgs source:
`nix-shell -I nixpkgs=/path/to/nixpkgs -p bash`

**Expected behavior**
The installation not failing.

**Additional context**
I think it has something to do with my system state. I encountered a similar problem with fetchGit, which would checkout dos line endings. After setting `git config --global core.autocrlf input` this Problem did not exist anymore.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.03.2819.f0924dbf552 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2819.f0924dbf552, unstable-20.09pre239164.b78e08e981a"`
 - channels(voidless): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97040
