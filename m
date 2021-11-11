From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 11 Nov 2021 21:10:24 +0000
Message-ID: <144253.r803917750@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#pullrequestreview-803917750
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff mostly LGTM, few nitpicks
* [x] Commits LGTM
* [x] Checked licenses for new packages
* [ ] Build via ``nix-review``: see errors below

I get a few errors when building ``pyscf``, even when single-threaded. The most alarming is
``
...
File "/build/source/pyscf/gto/basis/parse_nwchem.py", line 219, in search_seg
  with open(basisfile, 'r') as fin:
OSError: [errno 24] Too many open files '/build/source/pyscf/gto/basis/ano.dat'

Rank 1820 tests in 2536.987 s
FAILED (SKIP=4, errors=6)
```
