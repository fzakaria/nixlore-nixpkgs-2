From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: undefined variable 'boolToString'
Date: Mon, 26 Oct 2020 07:52:32 +0000
Message-ID: <101742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101742
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to build or install a packet, I get the following error message (independent of the packet).

```
oyren@tower ~/o/nixpkgs (master)> git rebase upstream/master
Current Branch master is up to date.
oyren@tower ~/o/nixpkgs (master)> nix-build -A nextcloud-client
error: undefined variable 'boolToString' at /home/oyren/oyren_nixpkgs/nixpkgs/lib/types.nix:552:42
(use '--show-trace' to show detailed location information)
oyren@tower ~/o/nixpkgs (master) [1]> nix-env -f . -iA portfolio
error: undefined variable 'boolToString' at /home/oyren/oyren_nixpkgs/nixpkgs/lib/types.nix:552:42
(use '--show-trace' to show detailed location information)
```

Might have something to do with the merge of https://github.com/NixOS/nixpkgs/pull/100456.

**To Reproduce**
Steps to reproduce the behavior:
1. git fetch upstream
2. git checkout master
3. git rebase upstream/master
4. nix-build -A nextcloud-client or nix-env -f . -iA portfolio



**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09beta1411.95d26c9a9f2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09beta1411.95d26c9a9f2, unstable-21.03pre248062.5265d49a36b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101742
