From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.torchvision: `UserWarning: Failed to load image Python extension: .../image.so`
Date: Tue, 01 Mar 2022 01:29:06 +0000
Message-ID: <162286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162286
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm getting an error trying to use torchvision:
```
/nix/store/nph95lnwyvrygjhjwrfxk9x9xh7klw6v-python3.9-torchvision-0.11.3/lib/python3.9/site-packages/torchvision/io/image.py:11: UserWarning: Failed to load image Python extension: /nix/store/nph95lnwyvrygjhjwrfxk9x9xh7klw6v-python3.9-torchvision-0.11.3/lib/python3.9/site-packages/torchvision/image.so: undefined symbol: _ZN5torch3jit17parseSchemaOrNameERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
  warn(f"Failed to load image Python extension: {e}")
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout https://github.com/samuela/cifar10-fast at https://github.com/samuela/cifar10-fast/commit/a660ec033899d10820a1e57b480f949d6033716e.
2. Follow the reproduction instructions [here](https://github.com/samuela/cifar10-fast#how-to-reproduce).
3. Observe the warning/failure:
```
[nix-shell:~/dev/cifar10-fast]$ nixGLNvidia-510.47.03 python dawn.py
Downloading datasets
/nix/store/nph95lnwyvrygjhjwrfxk9x9xh7klw6v-python3.9-torchvision-0.11.3/lib/python3.9/site-packages/torchvision/io/image.py:11: UserWarning: Failed to load image Python extension: /nix/store/nph95lnwyvrygjhjwrfxk9x9xh7klw6v-python3.9-torchvision-0.11.3/lib/python3.9/site-packages/torchvision/image.so: undefined symbol: _ZN5torch3jit17parseSchemaOrNameERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
  warn(f"Failed to load image Python extension: {e}")
```
### Expected behavior
torchvision to run without failure.

### Screenshots
n/a

### Additional context
See for context https://github.com/google/jax/discussions/9669.

### Notify maintainers

@ericsagnes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste hte result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-1028-aws, Ubuntu, 20.04.4 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(ubuntu): `"home-manager, nixgl"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162286
