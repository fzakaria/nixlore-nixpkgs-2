From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IO Error (open failed path://.snapshots errno:2 (No such file or directory)).
Date: Wed, 01 Feb 2023 14:40:48 +0000
Message-ID: <213989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213989
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
snapper cannot automatically create the .snapshots

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
  services.snapper.configs = {
    root = {
      subvolume = "/";
      extraConfig = ''
        ALLOW_GROUPS="wheel"
        TIMELINE_CREATE=yes
        TIMELINE_CLEANUP=yes
      '';
    };
  };
```
```sh
$ snapper create
IO Error (open failed path://.snapshots errno:2 (No such file or directory)).
```
### Expected behavior
Not IO Error

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Related PR: <https://github.com/NixOS/nixpkgs/pull/78046>

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.7, NixOS, 23.05 (Stoat), 23.05pre447289.9b97ad7b433`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(wzy): `"nixos, nixpkgs"`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/home/wzy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213989
