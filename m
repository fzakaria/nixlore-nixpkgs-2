From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos starts rngd on default installs
Date: Sun, 23 Aug 2020 08:15:42 +0000
Message-ID: <96067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96067
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On a fresh install of nixos, `rngd` is started at boot.

Not only do other nixpkgs issues point to `rngd` being the root cause for slow boots, but its functionality is redundant since kernel v3.17 (2014), which introduced a `krngd` task (in kernel space) that takes care of pulling in data from hardware RNGs into the “entropy pools”:

> commit be4000bc4644d027c519b6361f5ae3bbfc52c347
> Author: Torsten Duwe <duwe@lst.de>
> Date:   Sat Jun 14 23:46:03 2014 -0400
>
>     hwrng: create filler thread
>
>     This can be viewed as the in-kernel equivalent of hwrngd;
>     like FUSE it is a good thing to have a mechanism in user land,
>     but for some reasons (simplicity, secrecy, integrity, speed)
>     it may be better to have it in kernel space.
>
>     This patch creates a thread once a hwrng registers, and uses
>     the previously established add_hwgenerator_randomness() to feed
>     its data to the input pool as long as needed. A derating factor
>     is used to bias the entropy estimation and to disable this
>     mechanism entirely when set to zero.

**To Reproduce**
Steps to reproduce the behavior:
1. install nixos
2. reboot on the fresh install
3. `systemctl status rngd.service`

**Expected behavior**
`rngd` is not installed, as it does not provide useful functionality on the vast majority of installs.

**Notify maintainers**
@worldofpeace

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.60, NixOS, 20.03.2838.b83b54d0a83 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: []
module: [ security/rngd ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96067
