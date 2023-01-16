From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker run --add-host=NAME:host-gateway does not work
Date: Mon, 16 Jan 2023 18:18:21 +0000
Message-ID: <211124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211124
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to use the `add-host` feature from Docker, I get an `nil` entry in `/etc/hosts` inside of the container

### Steps To Reproduce

Steps to reproduce the behavior:

1. `docker run -ti --add-host=test:host-gateway ubuntu:latest`
2. `cat /etc/hosts`
3. It will contain
```
<nil>    test
```
### Expected behavior

`/etc/hosts` should contain a mapping between host's IP and `test`

### Notify maintainers

@offline @tailhook @vdemeester @periklis @mikroskeem @maxeaubrey

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.1421.e9ade2c8240`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11.1421.e9ade2c8240"`
 - channels(yrashk): `"nixos-unstable-23.05pre439706.9813adc7f7c, release-22.11.tar.gz-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211124
