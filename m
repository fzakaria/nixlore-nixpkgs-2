From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: googleearth-pro fails to start due to proj linking error
Date: Mon, 11 Oct 2021 07:43:19 +0000
Message-ID: <141239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141239
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`googleearth-pro` has a runtime linking error that prevents it from starting.

`libgisingest.so: undefined symbol: pj_set_searchpath`

NixOS/nixpkgs `master@3f405ae`
### Steps To Reproduce
Steps to reproduce the behavior:
`env NIXPKGS_ALLOW_INSECURE=1 nix-build -A googleearth-pro`

```$ /nix/store/a45c4w83y4a6lp794jf5qswfz8078nng-googleearth-pro-7.3.3.7786/bin/googleearth-pro
/nix/store/a45c4w83y4a6lp794jf5qswfz8078nng-googleearth-pro-7.3.3.7786/bin/.googleearth-pro-wrapped_: symbol lookup error: /nix/store/a45c4w83y4a6lp794jf5qswfz8078nng-googleearth-pro-7.3.3.7786/opt/google/earth/pro/libgisingest.so: undefined symbol: pj_set_searchpath
```

### Additional context
Linking `gdal_2` to `proj_7` instead of `proj` seems to fix the problem and allows the program to start. After it starts, it then just shows a blank black screen where the 3d view should be. Updating to the latest googleearth-pro release didn't fix anything. 

### Notify maintainers
@friedelino @SCOTT-HAMILTON 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.151, NixOS, 21.05.3740.ce7a1190a0f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3740.ce7a1190a0f, nixpkgs-unstable-21.11pre320922.ee084c02040"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: googleearth-pro
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141239
