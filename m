From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Mon, 18 Jan 2021 22:33:19 +0000
Message-ID: <109585.c762498348@nixpkgs.nixlore.dev>
In-Reply-To: <109585@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#issuecomment-762498348
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(FWIW, `HEAD~9` works fine.)

You first do the git rebase command you used. Then, you choose the commits you want to squash, but you must order them to come DIRECTLY AFTER the commit you want to squash them into. e.g.

```
pick asdf1 commit 1
pick asdf2 commit 2
pick asdf3 commit 3, intended to become part of commit 1
pick asdf4 commit 4, intended to become part of commit 2
pick asdf5 commit 5, intended to become part of commit 1
pick asdf6 commit 6, intended to become part of commit 1
pick asdf7 commit 7, intended to become part of commit 2
```

would become

```
pick asdf1 commit 1
squash asdf3 commit 3, intended to become part of commit 1
squash asdf5 commit 5, intended to become part of commit 1
squash asdf6 commit 6, intended to become part of commit 1
pick asdf2 commit 2
squash asdf4 commit 4, intended to become part of commit 2
squash asdf7 commit 7, intended to become part of commit 2
```

I usually use `fixup` instead of `squash`, since I don't care about the commit message most times.
