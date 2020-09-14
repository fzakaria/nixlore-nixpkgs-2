From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 14 Sep 2020 14:56:19 +0000
Message-ID: <97392.c692112594@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#issuecomment-692112594
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m having doubt whether allowing arbitrary turing complete predicates (aka before) is the best way to model DAGs. There’s no way to have any static introspection in the ordering short of actually running all the before functions.

Nix is a _lazy_ Turing complete language, which means that behind everything that "looks like data" is a thunk that may evaluate to bottoms like exceptions or the infinite recursion you seem to want to prevent somehow.
That said, an "adjacency list" representation, like `systemd.*.*.before`, may lend itself to a more efficient implementation. We don't seem to have needed a faster implementation of `toposort`, as far as I know.

> In particular, I don’t know if you can actually have any guarantees about the result being acyclic by modeling it this way?

The type _converts_ the definitions to a list that is sorted according to the `before` function. Such an outcome is not possible when the input is cyclic, so the non-exception result _is_ guaranteed to be acyclic.
