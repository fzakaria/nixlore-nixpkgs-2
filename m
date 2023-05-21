From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: diffoscope: building suggests to adding "tools" to allowUnfreePredicate
Date: Sun, 21 May 2023 18:45:36 +0000
Message-ID: <233278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233278
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`diffoscope` now depends on an unfree package named `tools` -- a too generic name to be used meaningfully in allowUnfreePredicate.

(Related: the fact that using diffoscope now requires accepting an unfree license is a regression since NixOS 22.11.)

### Steps To Reproduce
```
$ nix-build -A diffoscope
error: Package ‘androidsdk’ in /home/bf/nixpkgs/pkgs/development/mobile/androidenv/deploy-androidpackages.nix:64 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "tools"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Expected behavior
Packages having somewhat unique names, allowing `allowUnfreePredicate` to be used meaningfully.

### Notify maintainers

@dezgeg @danielfullmer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233278
