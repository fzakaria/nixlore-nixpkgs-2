From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5-rime: nonexistent config file
Date: Fri, 18 Feb 2022 15:38:38 +0000
Message-ID: <160682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160682
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. modified configuration.nix from:

```nix
  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ rime ];
  };
```

to:

```nix
  i18n.inputMethod = {
    enabled = "fcitx5";
    # ibus.engines = with pkgs.ibus-engines; [ rime ];
    fcitx5.addons = with pkgs; [ fcitx5-rime fcitx5-chinese-addons ];
  };
```
2. run `sudo nixos-rebuild boot` and `reboot`
3. see error log:
```console
W20220218 23:20:33.091089  1615 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/user.yaml'.
W20220218 23:20:33.091238  2614 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/default.yaml'.
W20220218 23:20:33.091269  2614 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/default.yaml'.
W20220218 23:20:33.091315  2614 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/default.yaml'.
W20220218 23:20:33.091328  2614 deployment_tasks.cc:185] schema list not defined.
W20220218 23:20:33.110857  1615 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/build/default.yaml'.
W20220218 23:20:33.110886  1615 config_data.cc:62] nonexistent config file '/home/elliot/.local/share/fcitx5/rime/user.yaml'.
```
4. fcitx5-rime can't work

### Expected behavior

fcitx5-rime can use after config

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@Vonfry 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"home-manager-21.11, nixos-21.11.334639.9ab7d12287c"`
 - channels(elliot): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160682
