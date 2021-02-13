From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvm_11: patch to recognize Genode platform triples
Date: Sat, 13 Feb 2021 11:10:29 +0000
Message-ID: <112278.c778601147@nixpkgs.nixlore.dev>
In-Reply-To: <112278@nixpkgs.nixlore.dev>
References: <112278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112278#issuecomment-778601147
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> git checkout -b X upstream/master points for me to this repository and pushes to upstream.

@SuperSandro2000 yeah, **this is expected and that's exactly why it works!** You're starting to drive me crazy thb... (excuse my directness but this is getting very annoying for me)

Here is proof for you that this does work (feel free to try to reproduce it):
```
$ git clone --depth=1 --sparse  https://github.com/NixOS/nixpkgs.git
Cloning into 'nixpkgs'...
remote: Enumerating objects: 40119, done.
remote: Counting objects: 100% (40119/40119), done.
remote: Compressing objects: 100% (26840/26840), done.
remote: Total 40119 (delta 916), reused 27151 (delta 566), pack-reused 0
Receiving objects: 100% (40119/40119), 25.97 MiB | 10.40 MiB/s, done.
Resolving deltas: 100% (916/916), done.

$ cd nixpkgs/

$ git remote rename origin upstream

$ git remote -v
upstream        https://github.com/NixOS/nixpkgs.git (fetch)
upstream        https://github.com/NixOS/nixpkgs.git (push)

$ git remote set-url --push upstream https://github.com/SuperSandro2000/nixpkgs.git

$ git remote -v
upstream        https://github.com/NixOS/nixpkgs.git (fetch)
upstream        https://github.com/SuperSandro2000/nixpkgs.git (push)

$ git checkout -b X upstream/master
Branch 'X' set up to track remote branch 'master' from 'upstream'.
Switched to a new branch 'X'

$ git status
On branch X
Your branch is up to date with 'upstream/master'.

nothing to commit, working tree clean

$ git commit --allow-empty -m test
[X 82e032ba] test

$ git push upstream HEAD:master
Username for 'https://github.com': X
Password for 'https://X@github.com':
remote: Invalid username or password.
fatal: Authentication failed for 'https://github.com/SuperSandro2000/nixpkgs.git/'
```

As you can clearly see Git attempted to push to `https://github.com/SuperSandro2000/nixpkgs.git/` and **NOT** `https://github.com/NixOS/nixpkgs.git`.

Please show me a reproducible (and realistic) case where this doesn't work or I take it as an acknowledgement that it does work.
Thanks!
