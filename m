From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Mon, 11 Jan 2021 16:47:40 +0000
Message-ID: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

When you set `boot.zfs.enableUnstable`, the zfsUnstable module and userspace packages get installed. Packages that compile against ZFS like Docker and libvirt are still built against zfsStable however.

I am not sure if this would cause issues but it certainly sounds like something that could.

**Expected behavior**
A clear and concise description of what you expected to happen.

All ZFS-dependant packages should be built with `zfs = zfsUnstable;` when it is enabled.

**Additional context**
Add any other context about the problem here.

Came up while investigating https://github.com/NixOS/nixpkgs/issues/109001

**Notify maintainers**

@Mic92 @globin @wizeman @hmenke @jcumming @fpletz

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109031
