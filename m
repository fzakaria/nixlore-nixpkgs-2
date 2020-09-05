From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system.copySystemConfiguration + flake = ThrownError
Date: Sat, 05 Sep 2020 18:52:04 +0000
Message-ID: <97252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97252
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to play a bit with flakes, having `system.copySystemConfiguration = true;` prevents the nixos-rebuild.
```
evaluating file '/nix/store/8anqrx7539im215b8p0ka5lhrzpbgj9z-source/nixos/lib/from-env.nix'
error: --- ThrownError ------------------------------------------------------------------------------------------------------------- nix
at: (276:68) in file: /nix/store/8anqrx7539im215b8p0ka5lhrzpbgj9z-source/nixos/modules/system/activation/top-level.nix

   275|         config.system.copySystemConfiguration
   276|         ''ln -s '${import ../../../lib/from-env.nix "NIXOS_CONFIG" <nixos-config>}' \
      |                                                                    ^
   277|             "$out/configuration.nix"

cannot look up '<nixos-config>' in pure evaluation mode (use '--impure' to override)

```
On a recent unstable:
c59ea8b8a0e7f927e7291c14ea6cd1bd3a16ff38

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97252
