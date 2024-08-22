From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: add vim-dirtytalk (wordlist)
Date: Thu, 22 Aug 2024 13:51:48 +0000
Message-ID: <199958.c2304730284@nixpkgs.nixlore.dev>
In-Reply-To: <199958@nixpkgs.nixlore.dev>
References: <199958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199958#issuecomment-2304730284
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @yavko,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/yavko/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d patch-1
git switch -c patch-1 upstream/master
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "psliwka/vim-dirtytalk"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
git commit --amend --no-edit
git push -f origin
```

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.

---

Also, `:DirtytalkUpdate` won't work on Nix. Is it possible to call it during the build of the plugin?
