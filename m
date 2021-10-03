From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.ccache.enable` + `.packageNames` has no effect
Date: Sun, 03 Oct 2021 19:07:42 +0000
Message-ID: <140410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140410
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Enabling ccache seems to have no effect. Repeated builds aren't sped up, the cache seems to remain empty.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `ccache`:
  ```nix
  programs.ccache.enable = true;
  programs.ccache.packageNames = [ "kalendar" "qt5" "qt5.qtbase" "kdeFrameworks" ];
  ```
2. `nixos-rebuild switch`
3. Build one of the listed packages
4. Check the cache:
  ```console
$ du -sh /var/cache/ccache
4.0K    /var/cache/ccache
$ nix-ccache --show-stats                 
Summary:
  Hits:               0 /    0
    Direct:           0 /    0
    Preprocessed:     0 /    0
  Misses:             0
    Direct:           0
    Preprocessed:     0
Primary storage:
  Hits:               0 /    0
  Misses:             0
  Cache size (GB): 0.00 / 5.00 (0.00 %)

Use the -v/--verbose option for more details.
  ```

### Expected behavior
- `ccache` is being used when building packages
- objects accumulate in the cache

### Notify maintainers
There is no recent maintenance of the `programs/ccache.nix` module besides generic changes/fixes.

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.66, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre319562.c21ba4f7bb4, unstable-small-21.11pre319918.96606addced"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: programs.ccache
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140410
