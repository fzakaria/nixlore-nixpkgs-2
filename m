From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: init at version 2.4.0
Date: Thu, 12 Nov 2020 14:04:25 +0000
Message-ID: <103229.r529116088@nixpkgs.nixlore.dev>
In-Reply-To: <103229@nixpkgs.nixlore.dev>
References: <103229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103229#pullrequestreview-529116088
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please fix the commit naming and history. The last 3 fix-ups should be squashed into the package init commit and the entry in the maintainer-list is usually a stand-alone commit before your first packaging commit.

```bash
git reset --soft HEAD~5 # throws away last 5 commits' information without resetting file changes
git reset HEAD pkgs/games/lunar-client/default.nix # remove lunar-client from staging area
git commit # "maintainers: add zyansheep"
git add pkgs/games/lunar-client/default.nix
git commit # "lunar-client: init at 2.4.0"

git log
# when you think the git history looks good
git push -f
```
