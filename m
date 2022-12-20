From: "victor-timofei" <victor-timofei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim uv_dlopen cannot open libstdc++
Date: Tue, 20 Dec 2022 13:41:55 +0000
Message-ID: <207003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207003
X-GitHub-Login: victor-timofei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Neovim cannot load the `libstdc++.so.6`. This prevents me using plugins such as `treesitter`.

### Steps To Reproduce
Steps to reproduce the behavior:
```sh
nix-env -iA nixpkgs.neovim
nvim +checkhealth
```

In the checkhealth there are errors saying:
```
failed to load: Failed to load parser: uv_dlopen: libstdc++.so.6: cannot open shared     object file: No such file or directory
```

### Expected behavior
Ability to load that library.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
OS Ubuntu 22.04

### Notify maintainers
@manveru @rvolosatovs

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-56-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207003
