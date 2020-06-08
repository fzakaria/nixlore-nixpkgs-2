From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.26.2 -> 2.27.0
Date: Mon, 08 Jun 2020 21:37:09 +0000
Message-ID: <89355.c640900989@nixpkgs.nixlore.dev>
In-Reply-To: <89355@nixpkgs.nixlore.dev>
References: <89355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89355#issuecomment-640900989
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer strange, both my local and the CI checks where fine so I would assume this is a regression from other changes (I'm currently rebuilding based on this PR to be sure). Do you have a Nixpkgs revision to reproduce?

**Update:** As expected:
```console
make[2]: Leaving directory '/build/git-2.27.0/t'
make[1]: Leaving directory '/build/git-2.27.0/t'
/nix/store/g9npdq652jxr9q1f7dpabsxl33ls9mv9-git-2.27.0

[nix-review@ava:~/worktrees/master]$ nix-build -A git.doc
/nix/store/p8mnvx04h4p4w4d6hgys0wp10qhals09-git-2.27.0-doc

[nix-review@ava:~/worktrees/master]$ find $(!!) | wc -l
find $(nix-build -A git.doc) | wc -l
882
```
