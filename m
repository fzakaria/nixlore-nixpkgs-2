From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flatcam.x86_64-linux is broken
Date: Sat, 13 Mar 2021 01:08:26 +0000
Message-ID: <116124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116124
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Flatcam fails to build

**To Reproduce**
With flakes: nix build -L github:NixOS/nixpkgs/b3ea24a4144884ab07ed4b8c48fddf4a292f1417#flatcam
Or build from master.
Or just look at Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/flatcam.x86_64-linux

**Additional context**
Complains about libspatialindex_c.

Git bisect is going poorly, seems like there was a version bump in mesa (very long rebuilds) and a period where `python3Packages.pillow` and `python3Packages.shapely` were broken causing an unrelated breakages in Flatcam.

**Notify maintainers**
@trepetti 

Maintainer information:
```yaml
attribute:
flatcam
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116124
