From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAM mount no longer able to open LUKS
Date: Thu, 25 May 2023 08:22:16 +0000
Message-ID: <233946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233946
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since #232873, `mount.crypt` fails to open LUKS home directories when invoked via `pam_mount`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a machine with `security.pam.mount.enable = true;` and `users.users.<name>.pamMount` set up.
2. Rebuild
3. Check logs

### Expected behavior
PAM mount should still be able to mount my home directory

### Screenshots
```
mai 25 09:19:29 harald lightdm[5232]: pam_unix(lightdm:session): session opened for user louis(uid=1001) by (uid=0)
mai 25 09:19:29 harald lightdm[5232]: (mount.c:68): Messages from underlying mount program:
mai 25 09:19:29 harald display-manager[5232]: (mount.c:68): Messages from underlying mount program:
mai 25 09:19:29 harald display-manager[5232]: (mount.c:72): /nix/store/xhyc7f22rd1yrig9f5f9a8yws4jj0m2h-pam_mount-2.19/bin/mount.crypt: You need to specify the mountpoint
mai 25 09:19:29 harald lightdm[5232]: (mount.c:72): /nix/store/xhyc7f22rd1yrig9f5f9a8yws4jj0m2h-pam_mount-2.19/bin/mount.crypt: You need to specify the mountpoint
mai 25 09:19:29 harald lightdm[5232]: (pam_mount.c:522): mount of /persist/home/louis.crypt failed
mai 25 09:19:29 harald display-manager[5232]: (pam_mount.c:522): mount of /persist/home/louis.crypt failed
```
### Additional context
Add any other context about the problem here.
My `cryptMountOptions` is `[]` (default)

### Notify maintainers
@NetaliDev @jzbor @yu-re-ka involved in the PR

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.29, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/nix/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/233946
