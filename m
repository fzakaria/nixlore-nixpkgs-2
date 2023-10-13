From: "haskelious" <haskelious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: umask statement triggered by users.ldap.bind.passwordFile has a global impact on NixOS activation scripts
Date: Fri, 13 Oct 2023 22:45:10 +0000
Message-ID: <260958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260958
X-GitHub-Login: haskelious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The usage of `users.ldap.bind.passwordFile` creates an activation script that leaks the umask setting to a restricted value of 0077, spilling over to subsequent unrelated activation scripts and possibly breaking functionality.

Folder permissions created in other activation scripts get unexpectedly some reduced permissions, causing access issues. For example access to secrets created for non-root users using [sops-nix](https://github.com/Mic92/sops-nix).

### Steps To Reproduce
Steps to reproduce the behavior:
1. build a NixOS configuration based on flakes
2. add `github:Mic92/sops-nix` as flake input and configure `sops-nix` as per guidelines at https://github.com/Mic92/sops-nix
3. set `users.ldap.enable = true` and set a `users.ldap.bind.passwordFile` to a local file
4. configure rest of the `users.ldap` settings for user authentication
5. rebuild (and activate) the system with `nixos-rebuild switch`
6. new `/etc/ldap.conf` file will be created/adjusted in the `users.ldap` activation phase
7. a generation folder in `/run/secrets.d/` will be created in the `sops-nix` activation script
8. verify that permissions on sops secrets generation folder in `/run/secrets.d/` has reduced permission as:
```
drwx------  2 root keys   0 Oct  1 18:44 31
```

### Expected behavior
Permissions on sops secrets generation folder should be accessible in read/execute to the `keys` group and accessible in execute to `others` as follows:
```
drwxr-x--x  2 root keys   0 Oct  1 18:44 31
```

It was suggested [here](https://github.com/Mic92/sops-nix/issues/415#issuecomment-1762303297) to run the activation script in a subshell so that umask setting does not affect other activation scripts.

### Additional context
Reference to the global umask setting in `users.ldap` module: https://github.com/NixOS/nixpkgs/blob/10a2d008cf8eafbf3069b8503a9d9bcbe3be0cad/nixos/modules/config/ldap.nix#L232

See also the reported issue in `sops-nix`: https://github.com/Mic92/sops-nix/issues/415

### Notify maintainers
@ju1m @Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.20230930.32dcb45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-23.05-small"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260958
