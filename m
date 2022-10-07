From: "bronson" <bronson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud warns about being unable to write to its configuration directory.
Date: Fri, 07 Oct 2022 17:46:00 +0000
Message-ID: <194951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194951
X-GitHub-Login: bronson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nextcloud warns about being unable to write to its configuration directory.

If you add `config_is_read_only = true` to config.php, that should make Nextcloud happy.

### Steps To Reproduce

Steps to reproduce the behavior:

1. Start Nextcloud 24.
2. Look at your log messages

### Expected behavior

One would expect Nextcloud to start without complaint.

### Screenshots

Example log:

```log
    Oct 06 18:50:37 jorne php[6416]: Cannot write into "config" directory!
    Oct 06 18:50:37 jorne php[6416]: This can usually be fixed by giving the web server write access to the config directory.
    Oct 06 18:50:37 jorne php[6416]: But, if you prefer to keep config.php file read only, set the option "config_is_read_only" to true in it.
    Oct 06 18:50:37 jorne php[6416]: See https://docs.nextcloud.com/server/24/go.php?to=admin-config
```

### Additional context

The link at the end of the log message tells more: https://docs.nextcloud.com/server/24/go.php?to=admin-config

### Notify maintainers

I don't see any maintainers in nextcloud.nix.

### Metadata

```console
[user@jorne:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3373.13cbe534ebe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.3373.13cbe534ebe"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194951
