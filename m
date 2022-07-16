From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `allowBroken` does not take effect
Date: Sat, 16 Jul 2022 01:01:22 +0000
Message-ID: <181666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181666
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have set `allowBroken = true` but Nix still does not attempt to build a broken package.

### Steps To Reproduce

Steps to reproduce the behavior:

```
mkdir -p ~/.config/nixpkgs &&
echo '{ allowBroken = true; }' > ~/.config/nixpkgs/config.nix &&
nix profile install nixpkgs#picolisp
```

```
error: Package ‘picoLisp-20.6’ in /nix/store/l4ysisamwr0jdf6w2za4zygj9ajlf0wb-source/pkgs/development/interpreters/picolisp/default.nix:55 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Expected behavior
Nix should attempt to build `picolisp`

### Notify maintainers

@Artturin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
atry-mbp:~ atry$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(atry): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/atry/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181666
