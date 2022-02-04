From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxPlugins.vim-tmux-navigator: Broken On NixOS
Date: Fri, 04 Feb 2022 17:38:58 +0000
Message-ID: <158146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158146
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

`tmuxPlugins.vim-tmux-navigator` works well for `vim` and `tmux` separately, but doesn't work correctly inside `vim` inside `tmux` (which is the whole reason this plugin exists).

### Steps To Reproduce

1. Enable `tmux` via `home-manager`:
`programs.tmux.enable = true;`.
2. Install `tmuxPlugins.vim-tmux-navigator`:
`programs.tmux.plugins = with pkgs.tmuxPlugins; [{ plugin = vim-tmux-navigator; }];`
3. Enter a `tmux` session.
4. Open another pane (you have 2 in total now).
5. Open `vim` in one of the panes.
6. Open several `vim` windows.
7. Try to navigate between the `vim` windows, and it will not work.

### Expected behavior

Navigation between `vim` windows should work inside `tmux`.

### Additional context

This issue is [known since 2016](https://github.com/christoomey/vim-tmux-navigator/issues/140). I'm actually very surprised it is still there till today. Someone [proposed a working solution](https://github.com/christoomey/vim-tmux-navigator/pull/171) to the plugin author, but the plugin author [refused to merge it](https://github.com/christoomey/vim-tmux-navigator/pull/171#issuecomment-315064855).

Now all NixOS users have to manually do tweaks to make it work, even though this is the purpose of the plugin, not a configuration option.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.94, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220124_0a70b37`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158146
