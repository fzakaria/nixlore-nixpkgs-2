From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice no longer works headlessly
Date: Sun, 26 Mar 2023 03:29:00 +0000
Message-ID: <223186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223186
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
i can no longer use libreoffice headlessly
i suspect this is due to the rewrite of the wrapper

additionally, the `libreoffice` binary is no longer provided, only `swriter` etc, which are supposed to be usable headlessly too

and maybe more impactful, attempting to launch the GUI with `swriter ./some.odt` doesn't work either

### Steps To Reproduce
Steps to reproduce the behavior:
1. create `some.odt`
2. `swriter --headless --convert-to pdf some.odt` -> `Error: source file could not be loaded`
3. or, `libreoffice --headless --convert-to pdf some.odt` -> `The program 'libreoffice' is not in your PATH. It is provided by several packages.`

for a known working .odt file or project using the headless feature, see [here](https://gitlab.com/evils/kicad-workshop) (already amended to attempt to use `swriter` instead of `libreoffice`)

### Expected behavior
`libreoffice some.odt` to open libreoffice with the appropriate sub-app with that file open
`swriter some.odt` to open libreoffice writer with that file open
`swriter --convert-to pdf some.odt` to yield `some.pdf`
`nix-shell --pure -p libreoffice --run "libreoffice --convert-to pdf some.odt` to yield `some.pdf`

### Screenshots
error window on `swriter handout.odt`
![image](https://user-images.githubusercontent.com/30512529/227753308-4a3b4aed-9cee-4232-9278-39909db38bfa.png)

### Notify maintainers

@7c6f434c 
@doronbehar due to 3966519d12be2fb3fded3420f1cc82d681b17b5d, the wrapper rewrite which seems to have introduced this issue

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.7, NixOS, 23.05 (Stoat), 23.05.git.9fd74a027f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-21.11pre301044.87807e64a5e, nixos-hardware"`
 - channels(evils): `"home-manager, nixos-unstable, nixpkgs"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223186
