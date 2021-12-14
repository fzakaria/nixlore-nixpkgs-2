From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Tue, 14 Dec 2021 09:11:50 +0000
Message-ID: <150239.c993329335@nixpkgs.nixlore.dev>
In-Reply-To: <150239@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#issuecomment-993329335
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use the `compile` script in the langs repo, it requires git and the repository to be in a correct shape. What we basically then need is to use `fetchGit` so that it keeps the `.git` directory:

```nix
src = fetchgit {
  url = "https://github.com/emacs-tree-sitter/tree-sitter-langs.git";
  rev = version;
  sha256 = "sha256-XQU73dzh/QhiOPBWE+wmiE2Yk4HnhM5b4dOVwfX9oxM=";
  fetchSubmodules = true;
};
```

We can evaluate `./script/compile all`, but before the build it runs `git submodule status --cached repos/nix` to all the language repos, and for some reason our `fetchgit` call leaves the repo in a dirty state, so that it removes all the files and adds them again. Is there a way to get a clean checkout with `fetchgit` that doesn't mess around with the repository?
