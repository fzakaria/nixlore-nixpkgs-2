From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsForQt5.plasma-workspace-wallpapers: Wallpaper selection is not persisted after garbage collection
Date: Wed, 02 Aug 2023 18:25:35 +0000
Message-ID: <246833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246833
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When choosing one of the wallpapers, Plasma will set it as a link to the wallpaper in the currently active `plasma-workspace-wallpapers`. When a newer version is updated to, and the old version is garbage collected, the link will no longer be valid, and the wallpaper will not be found, reverting back to the default.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Select one of the `plasma-workspace-wallpapers` wallpapers (but not the default one).
2. Change your version of `plasma-workspace-wallpapers`
3. Garbage collect the old `plasma-workspace-wallpapers`
4. Reboot (logging out and then in will probably work too, but I haven't tested)

### Expected behavior
The old wallpaper should be kept

### Notify maintainers
@ttuegel @nyanloutre 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.6, NixOS, 23.05 (Stoat), 23.05.2385.48e82fe1b1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246833
