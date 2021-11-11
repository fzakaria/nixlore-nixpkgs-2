From: "iagocq" <iagocq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.iso3166: hash mismatch for the derivation source
Date: Thu, 11 Nov 2021 05:05:54 +0000
Message-ID: <145454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145454
X-GitHub-Login: iagocq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
% nix build --substituters '' --no-link nixpkgs/master#python39Packages.iso3166.src
error: hash mismatch in fixed-output derivation '/nix/store/ljwa9c7yq4wdb2g05c4ishff5mb55ra3-source.drv':
         specified: sha256-PTuVjT/eIvgcUFT9ehVzzppbV/QI5NizLtSK3JL6SX8=
            got:    sha256-/y7c2qSA6+WKUP9YTSaMBjBxtqAuF4nB3MKvL5P6vL0=
```
It looks like the upstream repo was retagged. Doesn't really affect anyone until the package is rebuilt by hydra.

### Expected behavior
python3Packages.iso3166 source is retrieved.

### Additional context
I needed to rebuild some packages from source, and this is one of many that failed to build

### Notify maintainers
@zraexy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.iso3166
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145454
