From: "ShivanshuKantPrasad" <ShivanshuKantPrasad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pacakge `gimpPlugins.gmic` failed to build
Date: Fri, 20 Jan 2023 05:51:37 +0000
Message-ID: <211721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211721
X-GitHub-Login: ShivanshuKantPrasad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `gimpPlugins.gmic`
2. `nix build nixpkgs/nixos-unstable#gimpPlugins.gmic`

### Build log
```
error: builder for '/nix/store/d0y9vpmxhb6xwqv6d3zirkxb7hss0rhs-gmic-qt-gimp-3.1.6.drv' failed with exit code 1;
       last 10 log lines:
       >     CMAKE_INSTALL_OLDINCLUDEDIR
       >     CMAKE_INSTALL_SBINDIR
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       > 
       > -- Build files have been written to: /build/source/build
       > cmake: enabled parallel building
       > building
       > build flags: -j8
       > ninja: error: '/build/source/translations/filters/fr.qm', needed by 'gmic_gimp_qt_autogen/EWIEGA46WW/qrc_wip_translations.cpp', missing and no known rule to make it
```

Full log: https://gist.github.com/ShivanshuKantPrasad/87dbc749dc97d75eacb7db68f0837408

### Additional context
Package built successfully in #209831.
Package failed in #211445.
I assume package failed to built somewhere in between these two pull request.

### Notify maintainers
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230115.6dccdc4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(shivanshu): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211721
