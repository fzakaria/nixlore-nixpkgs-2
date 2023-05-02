From: "repomansez" <repomansez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: prismlauncher 6.3
Date: Tue, 02 May 2023 18:33:25 +0000
Message-ID: <229517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229517
X-GitHub-Login: repomansez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build the prismlauncher nixpkg

### Build log

[log](https://gist.github.com/repomansez/9b779d45762af544afe092de410a57f1)

### Additional context
I'm not really sure if this is an issue with the tomlplusplus nixpkg or with prismlauncher, because the error is related with prismlauncher not being able to build with system tomlplusplus and attempting to build the bundled one, which isn't there.
Adding this override to fetchSubmodules from the latest prismlauncher git commit fixes the issue:
```
    (final : prev: {
    prismlauncher-git = pkgs.prismlauncher.overrideAttrs (finalAttrs: previousAttrs: {
      src = pkgs.fetchFromGitHub {
        owner = "PrismLauncher";
        fetchSubmodules = true;
        repo = "PrismLauncher";
        rev = "64ba5e4ed1456bed159cfe7b41ed9175b8baf5c4";
        sha256 = "6uN7nF52xCIWt4/YcxMRe5T5Zun7DXX9y6shrMwOTok=";
        
      };
    });
  })
```
### Notify maintainers
@Scrumplex 
@Minion3665 
@Infinidoge 
@LunNova 
@muscaln 
@getchoo 

### Metadata

```console
these 4 paths will be fetched (0.74 MiB download, 9.87 MiB unpacked):
  /nix/store/1qx80zi1mfc9c9jwf7aac28xxsrymvz3-gnumake-4.4.1
  /nix/store/2l41rknsbh59vasrwdrxkv4zh9a2795k-patchelf-0.15.0
  /nix/store/gx4xdbrd5xf6sfqk94fmawawdnxxbzbn-file-5.44
  /nix/store/kk3qbkyrski18j8fwrpd5dgvplbdz7b2-stdenv-linux
copying path '/nix/store/gx4xdbrd5xf6sfqk94fmawawdnxxbzbn-file-5.44' from 'https://cache.nixos.org'...
copying path '/nix/store/1qx80zi1mfc9c9jwf7aac28xxsrymvz3-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/2l41rknsbh59vasrwdrxkv4zh9a2795k-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/kk3qbkyrski18j8fwrpd5dgvplbdz7b2-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05.20230502.f5c3f09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos, nixos-stable-22.11"`
 - nixpkgs: `/nix/store/3rfn91lqch3wchpgqamxl8sazbpnxbm9-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229517
