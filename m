From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.Nvim-R: init at 2021-12-04
Date: Thu, 22 Aug 2024 13:39:58 +0000
Message-ID: <151850.c2304703192@nixpkgs.nixlore.dev>
In-Reply-To: <151850@nixpkgs.nixlore.dev>
References: <151850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151850#issuecomment-2304703192
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @hqurve,

Would you mind rebasing (or more accurately recreating) this PR when you have a moment? It should ideally look like this:

```bash
git clone https://github.com/hqurve/nixpkgs && cd nixpkgs
git remote add upstream https://github.com/NixOS/nixpkgs
git fetch upstream
git checkout upstream/master
git branch -d NvimR
git switch -c NvimR upstream/master
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "jalvesaq/Nvim-R"'
nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater -n'
# then go to `pkgs/applications/editors/vim/plugins/generated.nix`
# and only include changes for this plugin
# also don't forget your changes in overrides.nix!
git commit --amend --no-edit
git push -f origin
```

If it's not something you're concerned about anymore, feel free to close the PR—no worries at all. I totally understand if too much time has passed.
