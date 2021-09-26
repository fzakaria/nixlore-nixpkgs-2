From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Chromedriver_can=E2=80=99t_find_libdbus_and_crashes?=
Date: Sun, 26 Sep 2021 16:14:31 +0000
Message-ID: <139547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139547
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`chromedriver --version` crashes with the following message
```
/nix/store/akd5fl2a2xz4rvmhvs347w93yhj2gg1h-chromedriver-94.0.4606.41/bin/chromedriver: error while loading shared libraries: libdbus-1.so.3: cannot open shared object file: No such file or directory
```
(on master, nixpkgs-unstable, nixos-unstable and nixos-21.05)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell --pure -p chromedriver --command 'chromedriver --version'`

### Expected behavior
Chromedriver should report its version.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
`git bisect` points towards commit 8d8b451f725b63edec06b033ff2bdaa2f0885b4e (so I guess new version added dependency on dbus)

### Notify maintainers

@cillianderoiste @marsam @primeos   

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.64, NixOS, 21.05.3216.ebf419e737b (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3339.056a3c1fae3"`
 - channels(ivan): `"nixpkgs-unstable-21.11pre317666.1a56d76d718"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- chromedriver
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139547
