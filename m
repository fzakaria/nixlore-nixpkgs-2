From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sourcehut: minio option does not do anything
Date: Wed, 16 Mar 2022 14:40:22 +0000
Message-ID: <164440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164440
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Setting `services.sourcehut.minio.enable = true` does not do anything

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable sourcehut and a service that requires object storage, such as pages
2. set `services.sourcehut.minio.enable = true` and `services.minio.enable = true`
3. pages complains that object storage is not configured

### Expected behavior
A clear and concise description of what you expected to happen.

sourcehut gets configured to use minio, like with postgresql and redis

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

It looks like there isn't any reference to the `minio` option in the service definition:
```
$ git grep minio nixos/modules/services/misc/sourcehut
nixos/modules/services/misc/sourcehut/default.nix:    minio = {
nixos/modules/services/misc/sourcehut/default.nix:      enable = mkEnableOption ''local minio integration'';
```
### Notify maintainers

~~@julm (sorry)~~ @ju1m @tomberek @eadwu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

the command breaks in the container I'm using, it's a nixos-unstable container

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164440
