From: "andreoss" <andreoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lightdm: session_real_run: assertion 'priv->argv != NULL' failed
Date: Wed, 23 Nov 2022 04:36:04 +0000
Message-ID: <202469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202469
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
lightdm does not run `.xsession` for `nixos` user (from `installation-cd-minimal.nix`),
shows a cursor and nothing else. Only happens for `nixos` user, if I add another user, `lightdm` works fine for him.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `installation-cd-minimal.nix`
2. Add `lightdm` & `.xsession` for `nixos` user
3. Build iso & boot it

### Expected behavior
lightdm starts a new session

### Additional context
In the display-manager.service logs, I can see
```
session_real_run: assertion 'priv->argv != NULL' failed
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 * nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.7-xanmod1, NixOS, 23.05 (Stoat), 23.05.20221123.dc7783e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(a): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202469
