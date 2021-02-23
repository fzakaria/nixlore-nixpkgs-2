From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-5.10.17 nvidia modules build failed
Date: Tue, 23 Feb 2021 05:28:04 +0000
Message-ID: <114075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114075
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Upgrading failed caused by a building failure of linux 5.10.17 module

**To Reproduce**
Steps to reproduce the behavior:
```
sudo nixos-rebuild boot --upgrade
```
**Expected behavior**
A clear and concise description of what you expected to happen.
`nixos-rebuild` command exit normally

**Screenshots**
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/2651231/108805255-a4045600-75da-11eb-9f3f-305a8884d6a6.png)
![image](https://user-images.githubusercontent.com/2651231/108805301-c007f780-75da-11eb-87b3-19c241d86239.png)

**Additional context**
Add any other context about the problem here.
Here are the error message copied from my terminal window:
```
/build/kernel/nvidia/nv-mmap.c:334:16: warning: this statement may fall through [-Wimplicit-fallthrough=]
  334 |             if (NV_ALLOW_CACHING(memory_type))
      |                ^
/build/kernel/nvidia/nv-mmap.c:336:9: note: here
  336 |         default:
      |         ^~~~~~~
/build/kernel/nvidia/nv-dma.c: In function 'nv_dma_is_map_resource_implemented':
/build/kernel/nvidia/nv-dma.c:631:37: error: implicit declaration of function 'get_dma_ops' [-Werror=implicit-function-declaration]
  631 |     const struct dma_map_ops *ops = get_dma_ops(dma_dev->dev);
      |                                     ^~~~~~~~~~~
/build/kernel/nvidia/nv-dma.c:631:37: warning: initialization of 'const struct dma_map_ops *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
/build/kernel/nvidia/nv-dma.c:646:16: error: dereferencing pointer to incomplete type 'const struct dma_map_ops'
  646 |     return (ops->map_resource != NULL);
      |                ^~
/build/kernel/nvidia/nv-dma.c:650:1: error: control reaches end of non-void function [-Werror=return-type]
  650 | }
      | ^
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2812.f18fbc33930 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/114075
