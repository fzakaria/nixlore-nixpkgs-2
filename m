From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ERROR: Could not find a version that satisfies the requirement packaging (from > ERROR: No matching distribution found for packaging
Date: Fri, 12 Aug 2022 22:16:01 +0000
Message-ID: <186352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186352
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    utils,
  }:
    utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {inherit system;};
      python = pkgs.python39.override {
        packageOverrides = pyfinal: pyprev: rec {
          clu = pyprev.buildPythonPackage rec {
            pname = "clu";
            version = "0.0.7";
            src = builtins.fetchTarball {
              sha256 = "sha256:0scpcw5vylg2f3fd8hgwr6zkcwl8kwq1m16p3yh6dqrcay3xx38p";
              url = "https://files.pythonhosted.org/packages/fc/dc/8dbb7f562c9d684b78be44b091d277775461dcdc9f3fce3732674c89b36b/clu-0.0.7.tar.gz";
            };
          };
        };
      };
    in {
      devShell = pkgs.mkShell {
        buildInputs = [python.pkgs.clu];
      };
      packages.default = python.withPackages (p: [p.clu]);
    });
}
```
1. `nix --extra-experimental-features flakes build`

### Build log
https://gist.github.com/ethanabrooks/17f81c76e540e7e2581920690aaf0a47

### Additional context
I am trying to add the [`clu`](https://pypi.org/project/clu/) library which exists in Pypi but seems to have been packaged weirdly. Thank you for your help!
Also, would it be possible to provide a pointer to the `buildPythonPackage` source code? I could not find it in the repo.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/l1993ah8cpzz300p2dmpk7j5nmp4ahq3-nix-info
copying path '/nix/store/l1993ah8cpzz300p2dmpk7j5nmp4ahq3-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-120-generic, Ubuntu, 20.04.4 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(ethanbro): `"home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186352
