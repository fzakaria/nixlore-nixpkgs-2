From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iterm2: builds as x86_64 on apple silicon
Date: Fri, 23 Jul 2021 20:05:56 +0000
Message-ID: <131269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131269
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The iterm2 attribute builds as an x86_64 binary on apple silicon.

### Steps To Reproduce
Steps to reproduce the behavior on an apple silicon machine:
`nix-env -i iterm2`

The resulting binary will be built for x86_64:
```
matthew@matthews-air ~ [1]> file .nix-profile/Applications/iTerm.app/Contents/MacOS/iTerm2 
.nix-profile/Applications/iTerm.app/Contents/MacOS/iTerm2: Mach-O 64-bit executable x86_64
```
### Expected behavior
It is built for `arm64`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
It maybe that we can't produce native `arm64` apps until  #101229 is fixed.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: iterm2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131269
