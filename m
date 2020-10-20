From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git error: No space left on device
Date: Tue, 20 Oct 2020 11:58:48 +0000
Message-ID: <101140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101140
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running nix-prefetch-git and specifying a revision I get an error of the form
```
fatal: sha1 file '.git/objects/pack/tmp_idx_QYKgAf' write error: No space left on device
``` 
Even though I have plenty of space left on my system. I noticed that the git repo is being created under /run/user/1000, which is a separate file system with much less space (779M total). That seems to be a thing NixOS set up on it's own, so I'm not sure how to change it.

**To Reproduce**
Steps to reproduce the behavior:
`nix-prefetch-git https://github.com/nixos/nixpkgs-channels.git 64916fe0776125e503898927a79c4d28fc68dadf`

**Expected behavior**
The repo will be pre-fetched

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
lots of people seem to work on this file but @Mic92 is the last

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.66, NixOS, 21.03pre244416.daaa0e33505 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244416.daaa0e33505, nixos-hardware"`
 - channels(qolen): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101140
