From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-container: re-enable `nixpkgs` option
Date: Thu, 24 Sep 2020 14:08:19 +0000
Message-ID: <98655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98655
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### This PR is superseded by #106767.

Since the introduction (https://github.com/NixOS/nixpkgs/pull/85570) of option `containers.<name>.pkgs`, the option `nixpkgs` (including `nixpkgs.pkgs`, `nixpkgs.config`, ...) was always ignored in container configs.

This option is now honored again if `pkgs == null`.

The default behavior (including its performance benefits by re-using `pkgs`) is unchanged.
**Edit:** The fixup commit reverts to the default behavior of 20.03/20.09 to fix existing container configs broken by https://github.com/NixOS/nixpkgs/pull/85570.

Also, remove the redundant definition of `baseModules`, which is identical to the [one in `eval-config.nix`](https://github.com/NixOS/nixpkgs/blob/f5061117b2b1b4df42190238d8d496337d8d9fd3/nixos/lib/eval-config.nix#L17).

### Reproduce

The following config was broken before and is fixed by this PR:
```bash
nix-build --no-out-link - <<'EOF'
let
  configuration = {
    containers.mycontainer = {
      pkgs = null;
      config = { pkgs, ... }: {
        nixpkgs.overlays = [ (self: super: {
          myval = "hello";
        }) ];
        networking.hostName = pkgs.myval;
      };
    };
  };
in
(import <nixpkgs/nixos> { inherit configuration; }).vm
EOF

# error: attribute 'myval' missing, at (string):9:31
```
Fixes #88621.
cc @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98655
base-commit: 373ddfaf8c2439e3154443d64545a7a3e8bb0178
