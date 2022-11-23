From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll: cannot update dependencies
Date: Wed, 23 Nov 2022 12:06:07 +0000
Message-ID: <202506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202506
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

jekyll uses bundix to generate a `gemset.nix` for its build, but this currently cannot be updated to fetch newer versions (or additional dependencies). It provides a `pkgs/applications/misc/jekyll/update.sh` script to update those gemset.nix files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. check out nixpkgs
2. `cd pkgs/applications/misc/jekyll`
3. `./update.sh`
4. `mkdir /tmp/x`
5. `cd /tmp/x`
6. `nix-shell -p jekyll -I nixpkgs=/path/to/nixpkgs`

This gives:

```
trying https://rubygems.org/gems/nokogiri-1.13.9.gem
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 4526k  100 4526k    0     0  8263k      0 --:--:-- --:--:-- --:--:-- 8274k
error: hash mismatch in fixed-output derivation '/nix/store/mplpgb70mks1ckz5db9i37g3rcjxn4bc-nokogiri-1.13.9.gem.drv':
         specified: sha256-jpO4rewilYATeZyGkNgcLN+KkLb26BUKsi4RiVhE14E=
            got:    sha256-lvN8G68CNNOuVMLImu9yINSoobA9JnX/dyNWWwoJVTE=
```

This seems similar to the problem described at #185841

### Expected behavior
A working jekyll

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 22.11 (Raccoon), 22.11.git.52b2ac8ae18M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202506
