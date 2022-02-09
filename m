From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix build ignores allowUnsupportedSystem in config.nix because it's impure
Date: Wed, 09 Feb 2022 02:23:19 +0000
Message-ID: <158740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158740
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When attempting to build a package for an unsupported system, ``nix build`` tells you to set ``{ allowUnsupportedSystem = true; }`` in ``~/.config/nixpkgs/config.nix``  to make it go ahead anyway. But this  does nothing.

**Steps To Reproduce**

```
$  cat ~/.config/nixpkgs/config.nix
{ allowUnsupportedSystem = true; }

$ nix build nixpkgs#pkgsCross.mingwW64.libbfd
error: Package ‘libbfd-2.35.2’ in /nix/store/z8jqr44vdiv3sikbvgy5f1yr6k2djj97-source/pkgs/development/libraries/libbfd/default.nix:47 is not supported on ‘x86_64-windows’, refusing to evaluate.

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

**Expected behavior**

Nix should attempt to build the package, or the error message should say that ``--impure`` must also be used in cases b) and c) (https://github.com/NixOS/nix/issues/6062#issuecomment-1032599603)

**Additional context**

Nix 2.4.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158740
