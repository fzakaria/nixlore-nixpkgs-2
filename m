From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.discordpy is broken
Date: Fri, 07 Jan 2022 21:19:03 +0000
Message-ID: <153897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153897
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
python3Packages.discordpy cannot be installed because of an unmet dependency.

### Steps To Reproduce

1. Create a directory with the following `flake.nix` file:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/?ref=e67c94a1adbb5cf8a0448bc9c434589b2dd293c2";
  outputs = { self, nixpkgs, ... }: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in {
    devShell.x86_64-linux = pkgs.mkShell {
      packages = [ (pkgs.python38.withPackages (ps: [ ps.discordpy ])) ];
    };
  };
}
```
2. Run `nix develop`

You’ll get the following error:
```
> Executing pipInstallPhase
> /build/source/dist /build/source
> Processing ./discord.py-1.7.3-py3-none-any.whl
> ERROR: Could not find a version that satisfies the requirement aiohttp<3.8.0,>=3.6.0 (from discord-py) (from versions: none)
> ERROR: No matching distribution found for aiohttp<3.8.0,>=3.6.0
```
Note that the package worked fine on NixOS 21.05, and it broke on 21.11 because of the update of aiohttp to 3.8.

### Expected behavior
The discordpy Python package installs just fine.

Using overrides to force using aiohttp 3.7.4.post0 (which in turn requires async-timeout 3.0.1) seems to be working (there’s probably a more elegant way to do it):
```nix
(python.pkgs.discordpy.override (oldAttrs: {
  aiohttp = ((python.pkgs.aiohttp.override (oldAioHttpAttrs: {
    async-timeout = (python.pkgs.async-timeout.overridePythonAttrs
      (oldPythonAttrs: rec {
        version = "3.0.1";
        src = python.pkgs.fetchPypi {
          inherit (oldPythonAttrs) pname;
          inherit version;
          sha256 =
            "sha256-DDyBagKNR/ZZ1v9cdFyyrPH5Ztof5cGcd6cCgrJfTF8=";
        };
      }));
  })).overridePythonAttrs (oldPythonAttrs: rec {
    version = "3.7.4.post0";
    src = python.pkgs.fetchPypi {
      inherit (oldPythonAttrs) pname;
      inherit version;
      sha256 = "sha256-XYTsxzFB0KDWHs4HQrt/9XUbBlfauEBfiZ086xBMx94=";
    };
  }));
}))
```
Note that [this library won’t receive further updates](https://gist.github.com/Rapptz/4a2f62751b9600a31a0d3c78100287f1) so we can’t expect it to be fixed to work with aiohttp 3.8.

### Notify maintainers
@IvarWithoutBones

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(sephi): `""`
 - channels(root): `"nixos-21.05.3980.f0869b1a2c0, nixos-hardware, nixos-unstable-21.11pre325810.2deb07f3ac4, taxi"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153897
