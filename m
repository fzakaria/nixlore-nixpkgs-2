From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ferdi half working
Date: Thu, 05 Nov 2020 21:44:07 +0000
Message-ID: <102969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102969
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ferdi crashes when started elsewhere than a `nix-shell --pure`

**To Reproduce**
Steps to reproduce the behavior:

1. use the official Ferdi AppImage https://github.com/getferdi/ferdi/releases/download/v5.5.0/Ferdi-5.5.0.AppImage
2. configure services
3. close it

i'm not sure, if this first part does anything for this issue

4. `nix-shell --packages ferdi --command ferdi` crashes after displaying this message
```
(electron) The default value of app.allowRendererProcessReuse is deprecated, it is currently "false".  It will change to be "true" in Electron 9.  For more information please check https://github.com/electron/electron/issues/18397
```
**Expected behavior**
Ferdi should be usable without `nix-shell`'s option  `--pure`

**Additional context**
I used to use Ferdi from there official AppImage (because it was not available for Nix when i looked for it)

With the `--pure` option, it works
```
nix-shell --pure --packages ferdi --command ferdi
(electron) The default value of app.allowRendererProcessReuse is deprecated, it is currently "false".  It will change to be "true" in Electron 9.  For more information please check https://github.com/electron/electron/issues/18397
(node:15488) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
(node:15488) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
(node:15488) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
(node:15488) DeprecationWarning: Passing functions, DOM objects and other non-cloneable JavaScript objects to IPC methods is deprecated and will throw an exception beginning with Electron 9.
```
**Notify maintainers**

@davidtwco

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.1500.edb26126d98 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(pinage404): `"home-manager-20.09, nixos-20.09.1599.d105075a1fd, nixos-unstable-21.03pre250162.34ad166a830"`
 - channels(root): `"nixos-20.09.1500.edb26126d98"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: ferdi
# i think, i'm not sure how to fill this "field"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102969
