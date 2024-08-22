From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cellular-automaton-nvim: init at unstable 2023-09-01
Date: Thu, 22 Aug 2024 14:13:09 +0000
Message-ID: <260973.c2304781125@nixpkgs.nixlore.dev>
In-Reply-To: <260973@nixpkgs.nixlore.dev>
References: <260973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260973#issuecomment-2304781125
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jfvillablanca,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/jfvillablanca/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d cellular-automaton-nvim
git switch -c cellular-automaton-nvim upstream/master
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "Eandrju/cellular-automaton.nvim"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.

---

BTW, this plugin no longer depends on treesitter
https://github.com/Eandrju/cellular-automaton.nvim/commit/de192436a89899a4e2e6f30aa68a199b9a439406
