From: "nikitawootten" <nikitawootten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `allowUnfreePredicate` is not respected with the `burpsuite` package
Date: Sun, 18 Jun 2023 18:53:32 +0000
Message-ID: <238466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238466
X-GitHub-Login: nikitawootten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to add `burpsuite` to my home-manager configuration I noticed that the unfree license check was tripping even when `burpsuite` was explicitly added to `nixpkgs.config.allowUnfreePredicate`.
This issue happens **both in `nixos` and `home-manager` flake modules**.

The unfree license check will not run even if the `nixpkgs.config.allowUnfreePredicate = (pkg: true);` workaround is used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add burpsuite to a nixos or home-manager 
```
...
environment.systemPackages = with pkgs; [ burpsuite ];
...
```
2. Observe the expected output:

```
       error: Package ‘burpsuite-2023.5.3’ in /nix/store/3mxad6ak2lm8iajjjlk58pfq2fzzzzag-source/pkgs/tools/networking/burpsuite/default.nix:64 has an unfree license (‘unfree’), refusing to evaluate.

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
             "burpsuite"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```
3. Amend the module with the suggested `allowUnfreePredicate` setting:
```
...
environment.systemPackages = with pkgs; [ burpsuite ];
# Also add the package name for good measure:
nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
  "burpsuite"
   "burpsuite-2023.5.3"
];
# This has also been tried:
#  nixpkgs.config.allowUnfreePredicate = (pkg: true);
...
```
4. Observe the same error as above.

### Expected behavior
When `burpsuite` is added to the `allowUnfreePredicate` using the method suggested by the license check, the module should evaluate without errors.

### Screenshots
N/A

### Additional context
* Setting the `allowUnfreePredicate` to always return true (`nixpkgs.config.allowUnfreePredicate = (pkg: true);`) does not fix the issue
* Skipping the license check entirely with `nixpkgs.config.allowUnfree = true;` does fix the issue
* I am using the nixpkgs unstable branch ("github:NixOS/nixpkgs/nixos-unstable") which is currently pointing at 3ad64d9e2d5bf80c877286102355b1625891ae9a

### Notify maintainers

@stepech 
@bennofs 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.32, NixOS, 23.11 (Tapir), 23.11.20230615.7c67f00`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238466
