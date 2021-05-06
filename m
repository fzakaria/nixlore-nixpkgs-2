From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: document --fetch-lfs flag
Date: Thu, 06 May 2021 11:32:15 +0000
Message-ID: <121905.c833451481@nixpkgs.nixlore.dev>
In-Reply-To: <121905@nixpkgs.nixlore.dev>
References: <121905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121905#issuecomment-833451481
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plain git doesn't know the 'lfs' subcommand, so this doesn't work.

```
$ ./result/bin/nix-prefetch-git --fetch-lfs https://github.com/nixos/nix
git: 'lfs' is not a git command. See 'git --help'.

The most similar command is
        log
```

(Yes, I know nix doesn't have LFS files, but the point is that git doesn't understand the 'lfs' subcommand.)

Should we add 'git-lfs' by default for nix-prefetch-git (and pkgs.fetchgit), or extend the documentation with examples on how to set it up (ugh?).

CC @jonringer
