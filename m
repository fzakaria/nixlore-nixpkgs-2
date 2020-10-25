From: "ghedamat" <ghedamat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build open-vm-tools due to missing libtirpc
Date: Sun, 25 Oct 2020 17:47:09 +0000
Message-ID: <101670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101670
X-GitHub-Login: ghedamat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

On latest unstable channel `nixos-rebuild switch` fails to build `open-vm-tools`

**To Reproduce**
Steps to reproduce the behavior:
I use the following settings in my config.nix
```
    virtualisation.vmware.guest.enable = true;
    virtualisation.vmware.guest.headless = true;
```

running `nixos-rebuils switch` returns the following error

```
checking for pthread_mutex_init in -lpthread... yes
checking for libtirpc (via pkg-config)... no
configure: tirpc is needed: yes
configure: error: cannot find libtirpc but it is required.
builder for '/nix/store/3n3rf6ik53bhrqvjf8dvz559bwywmjcw-open-vm-tools-11.1.0.drv' failed with exit code 1
cannot build derivation '/nix/store/j9d6935mvm2ganfl501hjr1jb10x04j1-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/19p91ys14mrjnrfhnqs9x3j64d2y3w4f-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rvwcnhncjrfjf7gzn9rjx4v7zlz5aapi-nixos-system-lurker-21.03pre248236.bd017760509.drv': 1 dependencies couldn't be built
error: build of '/nix/store/rvwcnhncjrfjf7gzn9rjx4v7zlz5aapi-nixos-system-lurker-21.03pre248236.bd017760509.drv' failed
```

Recompilation 
**Expected behavior**
The build should succeed

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@joamaki @ryantm  (apologies if I am pinging the wrong people here!)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 21.03pre244932.84d74ae9c9c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248236.bd017760509, unstable"`
 - channels(ghedamat): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - open-vm-tools
# a list of nixos modules affected by the problem
module:
```


---
Apologies if I didn't fill the above properly or if I am misreporting the issue. Happy to help in any way and thanks in advance!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101670
