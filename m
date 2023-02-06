From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: matrix-synapse service fails to build on nixos-21.11
Date: Mon, 06 Feb 2023 06:25:26 +0000
Message-ID: <214886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214886
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. run nixos-rebuild on ~~nixos-21.11~~ nixos-unstable with matrix-synapse enabled

### Build log
```
error: builder for '/nix/store/zq3pm50m3vlpwl6mf3fc253adasc5d03-python3.10-xmlschema-2.1.1.drv' failed with exit code 1;
       last 10 log lines:
adding 'xmlschema-2.1.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./xmlschema-2.1.1-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement elementpath<4.0.0,>=3.0.0 (from xmlschema) (from versions: none)
ERROR: No matching distribution found for elementpath<4.0.0,>=3.0.0

       For full logs, run 'nix log /nix/store/zq3pm50m3vlpwl6mf3fc253adasc5d03-python3.10-xmlschema-2.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/fi57zlmyjiild62dg76lqyj6zrchck66-python3.10-pysaml2-7.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kyrlp1i7isld0l0b6aiq54l0azmpw6ys-matrix-synapse-1.76.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bcj8kb4r3vy4ih0fvyi2f3snb5hpbqiz-homeserver.yaml.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibhscbl9pc6xisnciv7dv5hbw8sn8abk-matrix-synapse-register_new_matrix_user.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ii2pgqvpbrcj09nkrasfn9hcf0pkdgan-unit-matrix-synapse.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kybqzd4i7d3wyg6k246bazyza9lj68zn-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/msnwbrjqxq1zka4bzha2bkixc1sbja02-matrix-synapse-register_new_matrix_user_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zx992z1kl8ymfjydfm2dvcf6lglhcg8h-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qdrvzaj2iqr4k40fzrkfnv4s6zzp7rnk-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ks78fkzhdchfg8npdrmsqa112ncfrj18-nixos-system-feronia-22.11.20230205.cff83d5.drv' failed to build
```
### Additional context

### Notify maintainers

@jonringer for python3.xmlschema
@Ma27 @fadenb @mguentner @Ekleog @Ralith @dali99 @sumnerevans for matrix-synapse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.91, NixOS, 22.11 (Raccoon), 22.11.20230204.8e82401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214886
