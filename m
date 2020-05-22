From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.overlays not working inside NixOS containers
Date: Fri, 22 May 2020 18:21:40 +0000
Message-ID: <88621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88621
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Since the introduction of the `containers.*.pkgs` option in  https://github.com/NixOS/nixpkgs/pull/85570 on master and https://github.com/NixOS/nixpkgs/pull/88402 for release-20.03, overlays defined in containers with `nixpkgs.overlays` are no longer working.

**To Reproduce**
Execute this test: https://github.com/NixOS/nixpkgs/pull/88619/commits/0eec48c89a147ccc057d9512b6b51aef104ae952

**Expected behavior**
Overlays should work inside the containers.

**Notify maintainers**
@adisbladis (author of the change)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1942.6d68b920eb2 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(kea): `""`
 - channels(root): `"home-manager-20.03, nixos-20.03.1942.6d68b920eb2, nixos-19.09-19.09.2503.2efedf8fc74, nixos-unstable-20.09pre226148.0f5ce2fac0c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- containers.*.pkgs
- nixpkgs.overlays

# a list of nixos modules affected by the problem
module:
- nixos/modules/virtualisation/containers.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88621
