From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `nix-prefetch-url --unpack` command and `fetchzip` derivation do not agree on the sha256
Date: Sun, 31 Jan 2021 23:18:35 +0000
Message-ID: <111508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111508
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `nix-prefetch-url` command and `fetchzip` derivation do not agree on the sha256.
I am not sure which one's is "right" though... so I opened an issue both [on NixOS/nix](https://github.com/NixOS/nix/issues/4499) and here.

**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-prefetch-url` on a problematic url and store the sha256,
```bash
MYURL="https://github.com/coq/coq/archive/V8.13.0.zip"
MYSHA=$(nix-prefetch-url --unpack $MYURL)
```
2. Use `fetchzip` on the result:
```bash
nix-build -E "(import <nixpkgs> {}).fetchzip {url = \"$MYURL\"; sha256=\"$MYSHA\"; }"
```
3. Witness the mismatch:
```
these derivations will be built:
  /nix/store/vb5pvplcc3pcm7s8yhqjk5z2yhgpzl3k-source.drv
building '/nix/store/vb5pvplcc3pcm7s8yhqjk5z2yhgpzl3k-source.drv'...

trying https://github.com/coq/coq/archive/V8.13.0.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   113    0   113    0     0    515      0 --:--:-- --:--:-- --:--:--   513
100 8652k  100 8652k    0     0  7180k      0  0:00:01  0:00:01 --:--:-- 18.3M
unpacking source archive /build/V8.13.0.zip
hash mismatch in fixed-output derivation '/nix/store/qshi58p6j3xy776bzgihms5ngjkmlh2d-source':
  wanted: sha256:1l2c63vskp8kiyxiyi5rpgbmnv67ysn3y4lybd6nj0li5llibifispo
  got:    sha256:0sjbqmz6qcvnz0hv87xha80qbhvmmyd675wyc5z4rgr34j2l1ymd
error: build of '/nix/store/vb5pvplcc3pcm7s8yhqjk5z2yhgpzl3k-source.drv' failed
```
**Expected behavior**
Step 3. above should succeed, as it does with e.g. `MYURL="https://github.com/coq/coq/archive/V8.12.2.zip"`

**Additional context**
This problem was encountered while trying to update Coq here: https://github.com/NixOS/nixpkgs/pull/109479#issuecomment-761543777

**Notify maintainers**
@lukegb maybe?

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/qc02z6sqgpl5nfsyxpiiyj94fbkwrnl8-nix-info
copying path '/nix/store/qc02z6sqgpl5nfsyxpiiyj94fbkwrnl8-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 20.09.2812.f18fbc33930 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2812.f18fbc33930, nixos-unstable-21.03pre259928.2f47650c2f2"`
 - channels(cyril): `"nixpkgs-21.03pre264143.7d71001b796"`
 - nixpkgs: `/home/cyril/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: fetchzip
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111508
