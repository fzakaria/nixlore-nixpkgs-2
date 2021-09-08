From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metasploit no longer builds on unstable
Date: Wed, 08 Sep 2021 19:17:47 +0000
Message-ID: <137125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137125
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Metasploit no longer builds when pulled from unstable branch.

### Steps To Reproduce
Steps to reproduce the behavior:
`nix run nixpkgs/nixos-unstable#metasploit`

### Additional context
The commit https://github.com/NixOS/nixpkgs/commit/ee79ba102299e06b0b3d2cde443c85282a6a8588 seems to be the point at which it stops building.
[Example of failing build](https://github.com/NixOS/nixpkgs/files/7131266/build.txt)

This fails for me:
`nix run nixpkgs/ee79ba102299e06b0b3d2cde443c85282a6a8588#metasploit`
This runs as expected:
`nix run nixpkgs/c0e1f01e435e69be409a98d92934a51495ceb2c4#metasploit`

### Notify maintainers
@makefu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.61, NixOS, 21.05.20210902.6bfe71f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    metasploit
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137125
