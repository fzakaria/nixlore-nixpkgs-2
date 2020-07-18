From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpentTX doesn't compile due to gcc version
Date: Sat, 18 Jul 2020 19:27:23 +0000
Message-ID: <93438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93438
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`opentx` package is broken. The issue seems to be related to:

- Bug in GCC https://gcc.gnu.org/bugzilla/show_bug.cgi?id=36566
- The fact that we use incompatible gcc version https://github.com/opentx/opentx/issues/6529

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos.opentx`

**Expected behavior**
Build should work

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@elitak @lopsided98

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09pre234242.c71518e75bf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(marek): `"nixos-20.09pre217537.d96bd3394b7"`
 - channels(root): `"nixos-20.09pre234242.c71518e75bf, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: opentx
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93438
