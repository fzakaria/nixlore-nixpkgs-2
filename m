From: "b-eyselein" <b-eyselein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: makemkv: install mmglpsrv
Date: Mon, 02 Jan 2023 14:17:15 +0000
Message-ID: <208764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208764
X-GitHub-Login: b-eyselein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `makemkvcon` (v1.17.2 from unstable), it says `Failed to execute external program 'mmgplsrv' from location /nix/store/...`. This seems to be similar to  #173182 (`mmcextr`).

This doesn't seem to be a critical error, since makemkv functions normally afterward, only a warning, but I think that it may have something to do with `makemkvcon` not identifying the title of the disk but only using `title`?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `makemkv`
2. Try to convert a disk to .mkv

### Expected behavior
--

### Additional context
Maybe install `out/mmgplsrv` besides `out/makemkv` and `out/mmccextr`?

### Notify maintainers
@titanous

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1198.913a47cd064`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208764
