From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport-21.11] evolution-data-server: 3.42.1 -> 3.42.3
Date: Tue, 08 Feb 2022 18:16:41 +0000
Message-ID: <156318.c1032918992@nixpkgs.nixlore.dev>
In-Reply-To: <156318@nixpkgs.nixlore.dev>
References: <156318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156318#issuecomment-1032918992
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

master of nixpkgs-review seems ok so I'll self merge in the coming days is nobody complains.

<pre>
$  fnix run github:mic92/nixpkgs-review pr https://github.com/NixOS/nixpkgs/pull/156318#issuecomment-1027221739
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs release-21.11:refs/nixpkgs-review/0 pull/156318/head:refs/nixpkgs-review/1
Depuis https://github.com/NixOS/nixpkgs
 + 4b13f83bf08...1056d54a73a release-21.11         -> refs/nixpkgs-review/0  (mise à jour forcée)
 + 6d18192b31f...1294215caf6 refs/pull/156318/head -> refs/nixpkgs-review/1  (mise à jour forcée)
Compression automatique du dépôt en tâche de fond pour optimiser les performances.
Voir "git help gc" pour toute information sur le nettoyage manuel.
warning: Le dernier lancement de gc a rapporté l'erreur suivante. Veuillez corriger
la cause et supprimer .git/gc.log
Le nettoyage automatique n'aura pas lieu jusqu'à ce que le fichier soit supprimé.

fatal: bad object worktrees/nixpkgs1/HEAD
fatal: failed to run repack

$ git worktree add /home/symphorien/.cache/nixpkgs-review/pr-156318-2/nixpkgs 1056d54a73a7bb261e03f24358029c5caffd7867
Préparation de l'arbre de travail (HEAD détachée 1056d54a73a)
Mise à jour des fichiers: 100% (28992/28992), fait.
HEAD est maintenant à 1056d54a73a amazon-ec2-utils: 1.2 -> 2.0
$ git merge --no-commit --no-ff 1294215caf6a0f2a33f93ff824da206e750d393f
La fusion automatique a réussi ; stoppée avant la validation comme demandé
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/symphorien/.cache/nixpkgs-review/pr-156318-2/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/156318

12 packages marked as broken and skipped:
gnome.bijiben gnome.evolution_data_server gnome.folks gnome.gnome-documents gnome.gnome-photos gnome.gnome-tweak-tool gnome.gnome_control_center gnome.gnome_session gnome.gnome_shell gnome.gnome_terminal gnome.tracker-miners xmonad_log_applet

56 packages built:
adapta-gtk-theme almanah bubblemail calls chatty chrome-gnome-shell dropbox-cli elementary-planner empathy evolution evolution-data-server evolution-ews evolutionWithPlugins folks gnome-photos gnome.file-roller gnome.geary gnome.gnome-applets gnome.gnome-books gnome.gnome-boxes gnome.gnome-calendar gnome.gnome-contacts gnome.gnome-control-center gnome.gnome-flashback gnome.gnome-maps gnome.gnome-notes gnome.gnome-panel gnome.gnome-session gnome.gnome-shell gnome.gnome-terminal gnome.gnome-todo gnome.gnome-tweaks gnome.gnome-user-share gnome.nautilus gnome.nautilus-python gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher kgx pantheon.elementary-calendar pantheon.elementary-greeter pantheon.elementary-mail pantheon.elementary-session-settings pantheon.elementary-tasks pantheon.extra-elementary-contracts pantheon.file-roller pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-with-plugs pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators phosh synology-drive tracker-miners vimix-gtk-themes whitesur-gtk-theme

$ /nix/store/n8x6ig1yf8ffpa07mwvxg6b7ilrrvfy1-nix-2.4/bin/nix-shell /home/symphorien/.cache/nixpkgs-review/pr-156318-2/shell.nix
error: Package ‘dropbox’ in /home/symphorien/.cache/nixpkgs-review/pr-156318-2/nixpkgs/pkgs/applications/networking/dropbox/default.nix:80 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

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
</pre>
