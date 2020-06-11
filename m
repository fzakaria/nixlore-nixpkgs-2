From: "Habbie" <Habbie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: p11-kit binaries are in p11-kit.dev
Date: Thu, 11 Jun 2020 20:49:46 +0000
Message-ID: <90156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90156
X-GitHub-Login: Habbie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nix run p11-kit` does not provide the `p11-kit` binary, while I would expect it to.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix run p11-kit`
2. note `/nix/store/g42ihp14dd8hz4lmp0kysgfd16yqldry-p11-kit-0.23.20/bin` in `$PATH`
3. `ls: cannot access '/nix/store/g42ihp14dd8hz4lmp0kysgfd16yqldry-p11-kit-0.23.20/bin': No such file or directory`

**Expected behavior**
`p11-kit` (and `trust`) are installed for operator usage of p11-kit.

**Screenshots**
See step 3.

**Additional context**
It turns out the binaries are present when I do `nix run p11-kit.dev`.

Debian ships the binaries as part of the base non-dev package. RHEL/CentOS ship the `p11-kit` binary as part of `p11-kit` and have `trust` separated out into `p11-kit-trust`.

**Notify maintainers**
(based on git history, there is no meta.maintainers for p11-kit)
@worldofpeace @hedning 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.0-0.bpo.2-amd64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(peter): `"nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `/home/peter/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90156
