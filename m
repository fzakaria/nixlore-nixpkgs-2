From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS always imports all modules
Date: Thu, 09 Sep 2021 09:07:53 +0000
Message-ID: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS always imports all modules, leading to degrading performance as NixOS grows.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add many modules
2. Watch performance drop

But to really see the potential:

1. Make significant cuts in `modules-list.nix` and fix a few broken options references
2. Watch instantiation of `toplevel` go down from 4.0 to 1.4 seconds.

See proof of concept: https://github.com/hercules-ci/nixpkgs/commit/97dcbe8698b1332c90ba16cb5736e11d0097b061

### Expected behavior

New modules don't reduce NixOS evaluation performance. NixOS can scale in complexity.

### Additional context

I'll probably write an RFC suggesting the required refactorings and module authoring guidelines. This can all be achieved in a backcompatible manner, but the performance gains may be require some opting in.


### Notify maintainers

@Infinisil 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - nixos
 - lib.nixosSystem
# a list of nixos modules affected by the problem
module: # most of them
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137168
