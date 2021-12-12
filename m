From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Nyxt_browser_fails_to_build_on_aarch64-darwin,_`Package_?= =?utf-8?q?=E2=80=98notify-osd-0.9.34=E2=80=99_is_unsupported_on_aarch64-d?= =?utf-8?q?arwin`?=
Date: Sun, 12 Dec 2021 18:21:11 +0000
Message-ID: <150460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150460
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nyxt browser fails to build on aarch64-darwin, `Package ‘notify-osd-0.9.34’ is unsupported on aarch64-darwin`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#nyxt`
2. see error 

```sh
error: Package ‘notify-osd-0.9.34’ in /nix/store/0p89jb5wwh9wzs6mr8p527y9r6w1a27n-source/pkgs/applications/misc/notify-osd/default.nix:26 is not supported on ‘aarch64-darwin’, refusing to evaluate.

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
⏎                                                           
```

### Expected behavior
Package should install as expected 

### Notify maintainers
Nyxt: @nlewo @payas
notify-osd: @bodil 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(shauryasingh): `""`
 - channels(root): `"nixpkgs-21.11pre330454.9cae36cff14"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/150460
