From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bacula: systemd unit for bacula fights over permissions for /var/lib/bacula
Date: Wed, 27 May 2020 22:14:16 +0000
Message-ID: <89057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89057
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The application's "Working Directory" is hard-coded to /var/lib/bacula through the service modules.
The service module adds the user 'bacula' with a home-diretory of /var/lib/bacula

The application tries to write all its state-files as the user bacula.

Unfortunately, the package defined the following:
```
        StateDirectory = "bacula";
```
(https://github.com/NixOS/nixpkgs/blob/93b68c7cc5a4a84f83ee00020bf216a35d645e5e/nixos/modules/services/backup/bacula.nix#L525)

... that causes systemd to take ownership of /var/lib/bacula and chroot everything in it to root:root which causes the director to fail to start with ERR=Permission denied


**To Reproduce**
Steps to reproduce the behavior:
1. Attempt a fresh install of bacula

**Expected behavior**
I don't know - how are the maintainer's systems running?

What am I missing?

**Additional context**
FYI - I also had to add to my configuration.nix file:

systemd.services.bacula-dir.path = [ pkgs.gawk pkgs.mtx pkgs.mt-st pkgs.su ];

pkgs.su is needed so the pre-scripts can su to postgres to install/update the schemas.
pkgs.gawk is needed in some support scripts.

**Notify maintainers**

@domenkozar  lovek323 eleanor

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.42, NixOS, 20.09pre227068.bfdb43f1c37 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(red): `""`
 - channels(root): `"nixos-20.09pre227068.bfdb43f1c37"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89057
