From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNU parallel sem command does not work, behaves like parallel
Date: Mon, 01 Aug 2022 09:25:30 +0000
Message-ID: <184439.c1200948520@nixpkgs.nixlore.dev>
In-Reply-To: <184439@nixpkgs.nixlore.dev>
References: <184439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184439#issuecomment-1200948520
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ git clone https://git.savannah.gnu.org/git/parallel.git
Cloning into 'parallel'...
remote: Counting objects: 18804, done.
remote: Compressing objects: 100% (3023/3023), done.
remote: Total 18804 (delta 15462), reused 18804 (delta 15462)
Receiving objects: 100% (18804/18804), 20.87 MiB | 4.79 MiB/s, done.
Resolving deltas: 100% (15462/15462), done.
λ ls -al ./parallel/src/sem
lrwxrwxrwx jk users 8 B Mon Aug  1 10:19:35 2022  ./parallel/src/sem ⇒ parallel
```

> `testsuite/tests-to-run/parallel-local-10s.sh`
> Test if parallel invoked as sem will run parallel --semaphore

so yeah looks like the wrapping is breaking parallel detecting it was called as `sem`

We should probably run the testsuite after wrapping
