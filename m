From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Sat, 15 Jul 2023 22:17:01 +0000
Message-ID: <243520.c1636900600@nixpkgs.nixlore.dev>
In-Reply-To: <243520@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#issuecomment-1636900600
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just brainstorming here: what do you think about extracting out `findFirst` into `findFirstIndex` and reusing that here? Pseudocode being:
```
commonPrefixLength list1 list2 =
    let pairs = zipLists list1 list2
    let firstDiffIndex = findFirstIndex ({ fst, snd }: fst != snd) pairs
    if firstDiffIndex was found then
        firstDiffIndex
    else
        length pairs
```
Not sure about the performance of this or if `firstFindIndex` is the best generalization of the `foldl'` idea you have.
