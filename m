From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolibarr: assertion error when not using nginx
Date: Mon, 12 Dec 2022 10:43:48 +0000
Message-ID: <205760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205760
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I would like to use the dolibarr module without nginx. I plan to use caddy instead.
In my NixOS configuration, I have `services.nginx.enable = false;`.

All the nginx-related settings in the dolibarr module are ignored if `cfg.nginx != null` which is good.
However, this line is not: https://github.com/NixOS/nixpkgs/blob/64e0bf055f9d25928c31fb12924e59ff8ce71e60/nixos/modules/services/web-apps/dolibarr.nix#L318

I get the following output:
```
error:
       Failed assertions:
       - Exactly one of users.users.nginx.isSystemUser and users.users.nginx.isNormalUser must be set.

       - users.users.nginx.group is unset. This used to default to
       nogroup, but this is unsafe. For example you can create a group
       for this user with:
       users.users.nginx.group = "nginx";
       users.groups.nginx = {};
(use '--show-trace' to show detailed location information)
```

This happens with simply adding `services.dolibarr.enable = true;` to my config.

### Notify maintainers
@RaitoBezarius 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 23.05 (Stoat), 23.05.20221209.2dea0f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(gaetan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205760
