From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression of revisionWithDefault from lib/trivial.nix
Date: Tue, 22 Nov 2022 12:51:08 +0000
Message-ID: <202244.c1323631745@nixpkgs.nixlore.dev>
In-Reply-To: <202244@nixpkgs.nixlore.dev>
References: <202244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202244#issuecomment-1323631745
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one of the things that is different for a git submodule is that the `.git` folder isn't a folder, it's a textfile that contains (in my case) this:
```
$ cat nix/nixos-unstable/.git
gitdir: ../../.git/modules/nixpkgs
```

Then git uses the `.git` folder of the parent repository for keeping track of the data. This may be of interest since one of the paths resolved is `./. + ".git"`.
