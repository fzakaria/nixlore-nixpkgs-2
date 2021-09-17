From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cudatoolkit not building
Date: Fri, 17 Sep 2021 02:31:13 +0000
Message-ID: <138215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138215
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Cudatoolkit is not working. This is the last lines log:
```
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libcusolverMg.so.10.3.0.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnppitc.so.10.2.1.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnppig.so.10.2.1.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnvrtc-builtins.so.10.2.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libcurand.so.10.1.2.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnppicom.so.10.2.1.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnppidei.so.10.2.1.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libcusparse.so.10.3.1.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnvblas.so.10.2.2.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libnppicc.so.10.2.1.89...
patching /nix/store/ka3z9xmjzh2p5hdg7sdv8x8lzh432b6d-cudatoolkit-10.2.89/targets/x86_64-linux/lib/libcupti.so.10.2.75...
find: '/nix/store/vdyfjrkm8fvdfwx2a9r39sn5lbig80n2-cudatoolkit-10.2.89-doc': No such file or directory
patching /nix/store/vv761qax3j825pj4s46iq7c2n54s4g80-cudatoolkit-10.2.89-lib/lib/libcudart.so.10.2.89...
/nix/store/9jsp95c5r4pl1pdqzy9z405wj39czpwa-stdenv-linux/setup: line 100:   523 Segmentation fault      (core dumped) patchelf --set-rpath "$rpath2" --force-rpath $i
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add Cudatoolkit to your systempackages
2. Switch to new version

### Expected behavior

Cudatoolkit build

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

It seems to this is a error in `patchelf`. I think this already merged PR in `patchelf` fix this problem https://github.com/NixOS/patchelf/pull/319

### Notify maintainers

@danieldk @domenkozar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.3, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/etc/nixpkgs`

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138215
