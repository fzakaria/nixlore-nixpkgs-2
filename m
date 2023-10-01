From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Sun, 01 Oct 2023 18:10:48 +0000
Message-ID: <258407.c1742156862@nixpkgs.nixlore.dev>
In-Reply-To: <258407@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#issuecomment-1742156862
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the contributing guide, could you rename the commit title with `neovim: ...` please ? it helps the bot @ofborg know what to rebuild. 
Also because neovim is used to run tests in vim plugins, changing it triggers many rebuilds as can be seen in the tags  (if an input changes in a nix derivation, all packages depending on it are rebuilt). There is not a clear rule but when the rebuild count hits > 1000, you are usually recommended to target the merge to the staging branch. Because neovim triggers vim plugins rebuilds (which are quite fast), I sometimes merge directly into master but this time because I have several changes to neovim lined up, I would like to ask you to target "staging" as the merging branch. It's tricky to do this (please set the PR as draft before rebasing) but there is a guide here https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging 
The staging branch is where all the mass rebuilds go.
