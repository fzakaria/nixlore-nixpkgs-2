From: "SkyLeite" <SkyLeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-tools-lunarg fails to install with assertion error from vulkan-headers
Date: Sun, 20 Feb 2022 13:37:55 +0000
Message-ID: <161060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161060
X-GitHub-Login: SkyLeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`vulkan-tools-lunarg` fails to install with an assertion error from vulkan-headers

### Steps To Reproduce
Steps to reproduce the behavior:

1. Add the nixos-unstable channel
2. Run `nix-shell -p vulkan-tools-lunarg` --show-trace

### Expected behavior

vulkan-tools-lunarg installs normally

### Screenshots
```console
sky@home /mnt/hdd/projects/ALVR/packaging$ nix-shell -p vulkan-tools-lunarg --show-trace                       ✹v17
error: assertion '(version == (vulkan-headers).version)' failed

       at /nix/store/62fhzal89jx05gvaivj0zhy4w4g1qxjw-nixos-22.05pre353770.23d785aa6f8/nixos/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix:28:10:

           27|
           28|   src = (assert version == vulkan-headers.version;
             |          ^
           29|     fetchFromGitHub {

       … while evaluating the attribute 'src' of the derivation 'vulkan-tools-lunarg-1.2.189.1'

       at /nix/store/62fhzal89jx05gvaivj0zhy4w4g1qxjw-nixos-22.05pre353770.23d785aa6f8/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let

       … while evaluating the attribute 'buildInputs' of the derivation 'shell'

       at /nix/store/62fhzal89jx05gvaivj0zhy4w4g1qxjw-nixos-22.05pre353770.23d785aa6f8/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```
### Additional context
Provavly the same issue as https://github.com/NixOS/nixpkgs/issues/156272

### Notify maintainers

@expipiplus1

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
sky@home /mnt/hdd/projects/ALVR/packaging$ nix-shell -p nix-info --run "nix-info -m"                                                     1 ↵  ✹v17
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info
copying path '/nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"home-manager, nixos-22.05pre353770.23d785aa6f8, stable-21.05.4719.0fd9ee1aa36"`
 - channels(sky): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161060
