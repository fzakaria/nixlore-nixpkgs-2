From: "liji-canva" <liji-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perceptualdiff is not supported on Apple M1
Date: Wed, 03 Nov 2021 00:05:58 +0000
Message-ID: <144311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144311
X-GitHub-Login: liji-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `perceptualdiff` package is not supported on Apple M1. It gives the following error message

```
error: Package ‘perceptualdiff-2.1’ in /Users/lijiyu/code/nixpkgs/pkgs/tools/graphics/perceptualdiff/default.nix:18 is not supported on ‘aarch64-darwin’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd nixpkgs` on an Apple M1 Macbook.
2. `nix-build -A perceptualdiff`


### Expected behavior
We should be able to build the package successfully.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@uri-canva 

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre326916.7053541084b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144311
