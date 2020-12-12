From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Sat, 12 Dec 2020 17:36:59 +0000
Message-ID: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the introduction of option `containers.<name>.pkgs`, the `nixpkgs.*` options (including `nixpkgs.pkgs`, `nixpkgs.config`, ...) were always ignored in container configs, which broke existing containers.

This was due to `containers.<name>.pkgs` having two separate effects:
1. It sets the source for the modules that are used to evaluate the container.
2. It sets the `pkgs` arg (`_module.args.pkgs`) that is used inside the container  modules.
    This happens even when the default value of `containers.<name>.pkgs` is unchanged, in which
    case the container `pkgs` arg is set to the pkgs of the host system.
    Previously, the `pkgs` arg was determined by the `containers.<name>.config.nixpkgs.*` options.

This commit reverts the breaking change (2.) while adding a backwards-compatible way to achieve (1.).
It removes option `pkgs` and adds option `nixpkgs` which implements (1.).
Existing users of `pkgs` are informed by an error message to use option `nixpkgs` for (1.) or to achieve only (2.) by setting option `containers.<name>.config.nixpkgs.pkgs`.

The first three commits
`tests/containers-custom-pkgs: improve test`
`nixos-container: simplify 'pkgs' option type`
`nixos-containers: remove redundant eval-config args`
are refactorings without any functional changes.

### Reproduce

The following config was broken before and is fixed by this PR:
```bash
nix-instantiate --eval - <<'EOF'
let
  configuration = {
    containers.mycontainer = {
      config = { pkgs, ... }: {
        nixpkgs.overlays = [ (self: super: {
          myval = "hello";
        }) ];
        networking.hostName = pkgs.myval;
      };
    };
  };
in
(import <nixpkgs/nixos> { inherit configuration; }).vm.outPath
EOF

# error: attribute 'myval' missing, at (string):8:31
```
Fixes #88621.
cc @adisbladis

This PR is an improved version of #98655

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106767
base-commit: f3042e30785437f6cb2d99b15625b962fb96799f
