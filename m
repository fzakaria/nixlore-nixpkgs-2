From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.vim-Grammalecte: init at 2021-07-27
Date: Thu, 22 Aug 2024 13:37:37 +0000
Message-ID: <151095.c2304698119@nixpkgs.nixlore.dev>
In-Reply-To: <151095@nixpkgs.nixlore.dev>
References: <151095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151095#issuecomment-2304698119
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ThibautMarty,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/ThibautMarty/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d vim-grammalecte
git switch -c vim-grammalecte upstream/master
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "giusgad/pets.nvim"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.

---

Just a quick note: This plugin relies on Grammalecte, so you'll need to make sure it's included in overrides.nix [like this](https://github.com/NixOS/nixpkgs/blob/a4638fa3cbec7bdd5a79b212a75f1dc00957e011/pkgs/applications/editors/vim/plugins/overrides.nix#L316-L323).
