From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: help text for unfree outdated (and wrong)
Date: Sun, 14 Mar 2021 17:53:48 +0000
Message-ID: <116340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116340
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix profile install nixpkgs#google-chrome
error: Package ‘google-chrome-89.0.4389.90’ in /nix/store/rmgzwxjxjhpk57cgzmxrvm6cqpa1h1ab-source/pkgs/applications/networking/browsers/google-chrome/default.nix:156 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "google-chrome"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

```console
$ export NIXPKGS_ALLOW_UNFREE=1
$ bat ~/.config/nixpkgs/config.nix
───────┬──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
       │ File: /home/blaggacao/.config/nixpkgs/config.nix
───────┼──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ { allowUnfree = true; }
   2   │
───────┴─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
```

```console
$ nix profile install nixpkgs#google-chrome
error: Package ‘google-chrome-89.0.4389.90’ in /nix/store/rmgzwxjxjhpk57cgzmxrvm6cqpa1h1ab-source/pkgs/applications/networking/browsers/google-chrome/default.nix:156 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "google-chrome"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

at least `a)` & `c)` are misleading / wrong.

```console
$ nix --version
nix (Nix) 2.4pre20210308_1c0e3e4
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116340
