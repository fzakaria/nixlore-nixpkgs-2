From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mozc_tool` installed with `fcitx5-mozc` immediately closes with return code `255`
Date: Sun, 19 Mar 2023 04:42:28 +0000
Message-ID: <221958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221958
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
1. Enable `fcitx5-mozc` in `configuration.nix` and run `sudo nixos-rebuild switch`:
```nix
  i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [ fcitx5-mozc fcitx5-gtk ];
  };
```
2. Run `/run/current-system/sw/lib/mozc/mozc_tool --mode=config_dialog`
3. `mozc_tool` immediately closes with return code `255`.

### Expected behavior
`mozc_tool` window shows.

### Additional context
Same issue in `fcitx-mozc` (#72896) was fixed with `wrapQtApp`.

### Notify maintainers

@gebner who fixed #72896 (thanks!).

### Metadata

 - host os: `Linux 6.1.15, NixOS, 23.05 (Stoat), 23.05pre461735.1e2590679d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager, nixos, stable-22.11, unstable"`
 - channels(tbm): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221958
