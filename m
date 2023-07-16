From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Sun, 16 Jul 2023 00:03:22 +0000
Message-ID: <243520.c1636921681@nixpkgs.nixlore.dev>
In-Reply-To: <243520@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#issuecomment-1636921681
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this a little more, the following can also be a route if `commonPrefixLength` is otherwise not too useful by itself (which I am unsure about but think it might be only useful as a helper function for `commonPrefix`):

We use your algorithm and create the more general:
```
findFirstWithIndex = predicate: list:
    return first { index, value } matching predicate
```
and then use that to define:
```
takeWhile = predicate: list:
    let sentinel = findFirstWithIndex (elem: !(predicate elem)) list in
    if sentinel != null then
        take sentinel.index list
    else
        list
```
and finally:
```
commonPrefix = list1: list2:
    takeWhile (predicate comparing list1[i] with list2[i])
```
where forming that last predicate depends on some design decisions (like does `predicate` accept the index, do we use `zipLists`, do we first get the shorter list and take over it explicitly).
