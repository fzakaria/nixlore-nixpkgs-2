From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubenetes containerd does not build
Date: Wed, 19 May 2021 22:33:52 +0000
Message-ID: <123739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123739
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Following https://nixos.wiki/wiki/Kubernetes does not work as Kubernetes will not build.

**To Reproduce**
Steps to reproduce the behavior:
1. Follow https://nixos.wiki/wiki/Kubernetes
2. Try to build

**Expected behavior**
A successful build.

**Actual behavior**
```
[ERROR] trying https://github.com/containerd/containerd/archive/v1.5.1.tar.gz
[ERROR]   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
[ERROR]                                  Dload  Upload   Total   Spent    Left  Speed
[ERROR] 100   129  100   129    0     0    661      0 --:--:-- --:--:-- --:--:--   661
[ERROR] 100 7487k    0 7487k    0     0  3136k      0 --:--:--  0:00:02 --:--:-- 3545k
[ERROR] unpacking source archive /build/v1.5.1.tar.gz
[ERROR] hash mismatch in fixed-output derivation '/nix/store/bf4afhfzfligra8nj7kdzhd26liryzl1-source':
[ERROR]   wanted: sha256:1jwz53cpi9sxjsd1qr3sji1jai9wh3kfwspsgxnijhjs0bz8gvyn
[ERROR]   got:    sha256:16q34yiv5q98b9d5vgy1lmmppg8agrmnfd1kzpakkf4czkws0p4d
[ERROR] building '/nix/store/7yiw2qwhxxyhxr5a5v528zh2qissds08-certmgr.d.drv'...
[ERROR] cannot build derivation '/nix/store/s32i11xqx8acs2ba1bp07d2qx0w3b4xp-containerd-1.5.1.drv': 1 dependencies couldn't be built
[ERROR] cannot build derivation '/nix/store/5nqm53hzf0pf26g89jpr3qxirky0sg7j-system-path.drv': 1 dependencies couldn't be built
[ERROR] cannot build derivation '/nix/store/xh3nbmqslakjk38ngf0dsbvp2yjzb97y-unit-containerd.service.drv': 1 dependencies couldn't be built
[ERROR] cannot build derivation '/nix/store/fn0jrf2c7sqj10bzl944rn0w4r91xag8-unit-script-kubelet-pre-start.drv': 1 dependencies couldn't be built
[ERROR] cannot build derivation '/nix/store/6x5y2dxd2hbwjkkylp7giba4pfb7js7h-nixos-system-5dc508ed7c-21.05pre-git.drv': 1 dependencies couldn't be built
[ERROR] building '/nix/store/0yg6ap5b44h2b05vv5cz1gkfdcpg3jy8-system-path.drv'...
[ERROR] cannot build derivation '/nix/store/f6m64nc7h405cj0x2jgwf72rml7mryyv-colmena-hive.drv': 1 dependencies couldn't be built
[ERROR] error: build of '/nix/store/f6m64nc7h405cj0x2jgwf72rml7mryyv-colmena-hive.drv' failed
```

**Additional context**
None.

**Notify maintainers**

@johanot
@offlinehacker
@saschagrunert

**Metadata**

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-20.09.4132.52090c613ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- kubernetes
- containerd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123739
