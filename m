From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: acpica-tools
Date: Tue, 22 Aug 2023 13:11:48 +0000
Message-ID: <250764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250764
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *acpica-tools*

### Build log
```
trying https://acpica.org/sites/acpica/files/acpica-unix-20230331.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: acpica.org
Warning: Problem : timeout. Will retry in 1 seconds. 3 retries left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: acpica.org
Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: acpica.org
Warning: Problem : timeout. Will retry in 4 seconds. 1 retries left.
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: acpica.org
error: cannot download acpica-unix-20230331.tar.gz from any mirror
```
### Additional context

At first, acpica.org started redirecting to intel.com, breaking URLs: https://github.com/acpica/acpica/issues/883
Then, the domain went away entirely: https://github.com/acpica/acpica/issues/888
https://github.com/acpica/acpica/issues/857#issuecomment-1637138146 suggests a new url, but this doesn't seem to work for `20230331`.

### Notify maintainers

@tadfisher (maintainer)
@delroth (last person to bump the version)

### Metadata
```console
[user@system:~]$ nix run nixpkgs\#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.11 (Tapir), 23.11.20230819.d680ded`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(dominikh): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250764
