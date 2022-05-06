From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: allowUnfree is broken
Date: Fri, 06 May 2022 11:39:08 +0000
Message-ID: <171810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171810
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After https://github.com/NixOS/nixpkgs/commit/1c49b81263858c69b932da05ae63a7767b308e74 setting `nixpkgs.config.allowUnfree = true` has no effect.

(Probably same for `allowBroken` and `allowUnsupportedSystem`, didn't check)

(I guess it still works when set as explicit nixpkgs import attribute?  Didn't check either)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a system/home config that sets `nixpkgs.config.allowUnfree` in a module (not as nixpkgs import attribute)
2. Move to nixpkgs past https://github.com/NixOS/nixpkgs/commit/1c49b81263858c69b932da05ae63a7767b308e74
3. Watch you config break

### Additional context
My config is a flake, could that be somehow relevant?

### Notify maintainers
@Artturin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05.20220506.e23ece8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `""`
 - channels(cmm): `""`
 - nixpkgs: `/home/cmm/.config/home/input/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171810
