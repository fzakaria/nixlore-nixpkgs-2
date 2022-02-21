From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgovirt: clean up
Date: Mon, 21 Feb 2022 14:56:23 +0000
Message-ID: <161101.r888795465@nixpkgs.nixlore.dev>
In-Reply-To: <161101@nixpkgs.nixlore.dev>
References: <161101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161101#pullrequestreview-888795465
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the improvements! Learning a lot :)

Built locally and verified functionality of downstream dep virt-viewer.

nixpkgs-review:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/…/.cache/nixpkgs-review/rev-e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c/nixpkgs 29ad20e6f9bff2c8c8a016228176f21c9c399bae
Preparing worktree (detached HEAD 29ad20e6f9b)
Updating files: 100% (29588/29588), done.
HEAD is now at 29ad20e6f9b Merge pull request #161151 from r-ryantm/auto-update/python3.10-pynetbox
$ nix-env --option system x86_64-linux -f /home/…/.cache/nixpkgs-review/rev-e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/…/.cache/nixpkgs-review/rev-e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c/nixpkgs -qaP --xml --out-path --show-trace --meta
82 packages updated:
adapta-gtk-theme almanah bubblemail calls cawbird chatty cheese chrome-gnome-shell cinnamon-common cinnamon-control-center cinnamon-gsettings-overrides cinnamon-screensaver dropbox-cli elementary-calendar elementary-greeter elementary-mail elementary-photos elementary-planner elementary-session-settings elementary-tasks empathy evolution evolution-data-server evolution-ews evolution-with-plugins feedreader file-roller file-roller file-roller-contract-unstable folks geary gfbgraph gnome-applets gnome-books gnome-boxes gnome-calendar gnome-contacts gnome-control-center gnome-documents gnome-flashback gnome-initial-setup gnome-maps gnome-music gnome-notes gnome-online-accounts gnome-online-miners gnome-panel gnome-photos gnome-recipes gnome-session gnome-shell gnome-shell-extension-EasyScreenCast gnome-shell-extension-gsconnect gnome-shell-extension-night-theme-switcher gnome-terminal gnome-todo-unstable gnome-tweaks gnome-user-share grilo-plugins gvfs kgx-unstable libgdata libgovirt libzapojit mailnag nautilus nautilus-python phosh python3.9-nautilus-open-any-terminal rest shotwell switchboard switchboard-plug-onlineaccounts totem tracker-miners vimix-gtk-themes virt-viewer whitesur-gtk-theme wingpanel wingpanel-applications-menu wingpanel-indicator-datetime xmonad-log-applet-gnomeflashback-unstable

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/…/.cache/nixpkgs-review/rev-e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c/build.nix
2 packages marked as broken and skipped:
gnome.gnome-documents xmonad_log_applet

80 packages built:
adapta-gtk-theme almanah bubblemail calls cawbird chatty chrome-gnome-shell cinnamon.cinnamon-common cinnamon.cinnamon-control-center cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver dropbox-cli elementary-planner empathy evolution evolution-data-server evolution-ews evolutionWithPlugins feedreader folks gfbgraph gnome-online-accounts gnome-photos gnome-recipes gnome.cheese gnome.file-roller gnome.geary gnome.gnome-applets gnome.gnome-books gnome.gnome-boxes gnome.gnome-calendar gnome.gnome-contacts gnome.gnome-control-center gnome.gnome-flashback gnome.gnome-initial-setup gnome.gnome-maps gnome.gnome-music gnome.gnome-notes gnome.gnome-online-miners gnome.gnome-panel gnome.gnome-session gnome.gnome-shell gnome.gnome-terminal gnome.gnome-todo gnome.gnome-tweaks gnome.gnome-user-share gnome.gvfs gnome.nautilus gnome.nautilus-python gnome.totem gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher grilo-plugins kgx libgdata libgovirt librest libzapojit mailnagWithPlugins nautilus-open-any-terminal pantheon.elementary-calendar pantheon.elementary-greeter pantheon.elementary-mail pantheon.elementary-photos pantheon.elementary-session-settings pantheon.elementary-tasks pantheon.file-roller pantheon.file-roller-contract pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-with-plugs pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators phosh shotwell tracker-miners vimix-gtk-themes virt-viewer whitesur-gtk-theme

$ nix-shell /home/…/.cache/nixpkgs-review/rev-e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c/shell.nix
error: Package ‘dropbox’ in /home/…/.cache/nixpkgs-review/rev-e70d829bdb9f51d82e1ef54e444964e6dcf5ed3c/nixpkgs/pkgs/applications/networking/dropbox/default.nix:80 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "dropbox"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
$ git worktree prune
nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"  112.20s user 12.16s system 9% cpu 21:10.23 total
```

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
