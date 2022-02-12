From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot entries broken, ignoring generation 'None'
Date: Sat, 12 Feb 2022 19:02:07 +0000
Message-ID: <159623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159623
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously filed as https://github.com/NixOS/nix/issues/6076

**Describe the bug**

When running `nix-rebuild`, it prints a bunch of `ignoring generation 'None'`.

No new boot entries are being created.

**Steps To Reproduce**

run `sudo nixos-rebuild switch --upgrade`
```
ignoring generation 'None' in the list of boot entries because of the following error:
65
ignoring generation 'None' in the list of boot entries because of the following error:
66
ignoring generation 'None' in the list of boot entries because of the following error:
67
```
and so on...

**Expected behavior**
### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
it should create new boot entries

**`nix-env --version` output**

2.6.0

**Additional context**

in `/boot/loader/entries/`, there is a bunch of empty files like `nixos-generation-65.conf.tmp`.

I figure out that `/boot/` is full by trying to write the entries manually. `nixos-upgrade` should figure that out and give feedback with advice on cleaning up kernels.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159623
