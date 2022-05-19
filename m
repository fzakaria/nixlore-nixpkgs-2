From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant with many (all) components fails
Date: Thu, 19 May 2022 18:38:00 +0000
Message-ID: <173662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173662
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps an extreme edge case here, but...

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable home-assistant with all components
```nix
services.home-assistant = {
    enable = true;
    package = (pkgs.home-assistant.override {
        extraComponents = pkgs.home-assistant.availableComponents;
    }).overrideAttrs (oldAttrs: {
        doInstallCheck = false;
    });
};
```
2. Initiate a nixos-rebuild

### Build log
```
# nixos-rebuild boot
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/0lzpr7vd9v82wwc0v75pzhj6340lqckz-homeassistant-2022.4.7.drv' failed with exit code 1;
       last 2 log lines:
       > 
       > ErroSysError{executing '/nix/store/ldyxgarwyhqfvsck38g0s8caxqgmxcfk-bash-5.1-p16/bin/bash': Argument list too long
       For full logs, run 'nix log /nix/store/0lzpr7vd9v82wwc0v75pzhj6340lqckz-homeassistant-2022.4.7.drv'.
error: 1 dependencies of derivation '/nix/store/9xxs84k2qcray42n8lkkb3c7rcgfdl3g-unit-home-assistant.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/awkm0k1sb4d0j19akv3jfdv3hgqsxywv-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/771rqmapglix76rzr2k2swws4ylj3cc5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdrgm7m4zpp9g3x8fij67l816cpqw8dd-nixos-system-2maccabees-22.05.20220426.e10da1c.drv' failed to build

```

### Additional context
It might be something of an edge case to want to enable all available components, but the failure to build does not bode well for anyone who does require a large number of components.

I'm running on 21.11 and changed the build to include all components while upgrading to unstable.

### Notify maintainers
@fab
@globin 
@hexa
@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-21.11.336854.29abf698b38"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173662
