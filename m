From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Mon, 17 Jan 2022 19:16:06 +0000
Message-ID: <150239.c1014827391@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-1014827391
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to get a clean checkout with fetchgit that doesn't mess around with the repository?

Maybe you've already found this, but part of the issue seems to be that `fetchgit` by default doesn't keep the `.git` directory, so the `git submodule` commands run by [tree-sitter-langs-build.el](https://github.com/emacs-tree-sitter/tree-sitter-langs/blob/master/tree-sitter-langs-build.el) will fail.

Apparently there's a way to keep `.git` around by passing `leaveDotGit = true` to `fetchgit`. Although it seems like it's generally [discouraged](https://discourse.nixos.org/t/keep-git-folder-in-when-fetching-a-git-repo/8590/9), that might be a way forward here?
