From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.pets-nvim: init at 2023-05-24
Date: Thu, 22 Aug 2024 13:26:07 +0000
Message-ID: <258842.c2304672180@nixpkgs.nixlore.dev>
In-Reply-To: <258842@nixpkgs.nixlore.dev>
References: <258842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258842#issuecomment-2304672180
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @shadeyg56,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/shadeyg56/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d pets-nvim
git switch -c pets-nvim upstream/master
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "giusgad/pets.nvim"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.

---

Also, I see that `pets.nvim` has dependencies, please include it like this:
https://github.com/NixOS/nixpkgs/blob/bd4f00ac7fa6b641777b5a7fb08911c456b4ed01/pkgs/applications/editors/vim/plugins/overrides.nix#L197-L199
