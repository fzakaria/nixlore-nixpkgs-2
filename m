From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd: missing systemd unit tmp.mount
Date: Fri, 12 Jun 2020 14:04:41 +0000
Message-ID: <90188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90188
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`tmp.mount` appears in the result of `systemctl list-units --state not-found`. See #88597 for context.

**Expected behavior**
`tmp.mount` should not appear in the result of `systemctl list-units --state not-found`.

**Additional context**
- `basic.target` has a reference on `tmp.mount` (see `systemctl cat basic.target`).
- `basic.target` is included in: https://github.com/NixOS/nixpkgs/blob/e9a0ec8142c366777792d12e97798eb81ade0de7/nixos/modules/system/boot/systemd.nix#L16
- should [nixpkgs/nixos/modules/system/boot/systemd.nix](https://github.com/NixOS/nixpkgs/blob/e9a0ec8142c366777792d12e97798eb81ade0de7/nixos/modules/system/boot/systemd.nix) also include `tmp.mount`?

**Notify maintainers**
@flokli 

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- nixos/systemd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90188
