From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.nbd.server generates broken configuration
Date: Sun, 17 Apr 2022 19:28:24 +0000
Message-ID: <169103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169103
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Configuration snippet like this:
```nix
{ config, lib, ... }:

{
  services.nbd.server = {
    enable = (lib.length (lib.attrNames config.services.nbd.server.exports)) > 0;
    listenAddress = "0.0.0.0";

    exports = {
      aarch64-ubuntu = {
        path = "/dev/zvol/htank/nbd/aarch64-ubuntu";
        allowAddresses = [ "10.122.0.0/24" ];
      };
      x86_64-ubuntu = {
        path = "/dev/zvol/htank/nbd/x86_64-ubuntu";
        allowAddresses = [ "10.122.0.0/24" ];
      };      
    };
  };
}
```
...will yield a configuration like:
```ini
[aarch64-ubuntu]
;; ...

[general]
;; ...

[x86_64-ubuntu]
;; ...
```
However nbd-server expects `[general]` section to always appear before export sections, otherwise it complains about not being able to find general section. I'd say this is upstream's fault because this order should not matter, but here we are.

### Expected behavior

`[general]` section to always appear before export sections.

### Notify maintainers

@scvalex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05.20220325.30d3d79`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `""`
 - channels(mark): `""`
 - nixpkgs: `/nix/store/m2vv0bxfchzrjngx8wi0i7dhzb9q2g50-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169103
