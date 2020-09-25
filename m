From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: init hsd, hs-airdrop, hs-client
Date: Fri, 25 Sep 2020 14:06:47 +0000
Message-ID: <98725.r496454525@nixpkgs.nixlore.dev>
In-Reply-To: <98725@nixpkgs.nixlore.dev>
References: <98725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98725#pullrequestreview-496454525
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The code looks good, but the commits should be separated for each new package you introduce to fit [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). Since regenerating `nodePackages` would take a lot of time, you can just recreate the commits without changing the contents of this PR itself:

```sh
git reset --mixed HEAD~ # undos the commit without changing the working tree
git add pkgs/development/node-packages/default.nix
git add -p pkgs/development/node-packages/node-packages.json # add hsd
git commit -m "nodePackages.hsd: init at 2.2.0"
git add -p pkgs/development/node-packages/node-packages.json # add hs-airdrop
git commit -m "nodePackages.hs-airdrop: init at 0.9.0"
git add -p pkgs/development/node-packages/node-packages.json # add hs-client
git commit -m "nodePackages.hs-client: init at 0.0.9"
git add pkgs/development/node-packages/node-packages.nix
git commit -m "nodePackages: update"
git push -f
```
