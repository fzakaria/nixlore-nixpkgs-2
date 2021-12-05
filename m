From: "jenpaff" <jenpaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot build glibc on macOS
Date: Sun, 05 Dec 2021 15:42:12 +0000
Message-ID: <148724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148724
X-GitHub-Login: jenpaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
error: Package ‘glibc-2.33-56’ in /nix/store/sc59ybgf7k0z8s0ksccskbyrdi0bhy1c-nixpkgs-22.05pre335173.56cbe42f166/nixpkgs/pkgs/development/libraries/glibc/default.nix:149 is not supported on ‘x86_64-darwin’, refusing to evaluate.

### To Reproduce
- Install latest version
- `nix-env -i glibc`

### Expected behavior
glibc should build

### Additional context
```
> nix-env -i glibc
warning: there are multiple derivations named 'glibc-2.33-56'; using the first one
installing 'glibc-2.33-56'
error: Package ‘glibc-2.33-56’ in /nix/store/sc59ybgf7k0z8s0ksccskbyrdi0bhy1c-nixpkgs-22.05pre335173.56cbe42f166/nixpkgs/pkgs/development/libraries/glibc/default.nix:149 is not supported on ‘x86_64-darwin’, refusing to evaluate.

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

### Notify maintainers
@veprbl 

sounded similar to the PR you've sent a while back: https://github.com/NixOS/nixpkgs/pull/107744 

### Metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-22.05pre335173.56cbe42f166"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148724
