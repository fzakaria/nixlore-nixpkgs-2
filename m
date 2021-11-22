From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modules, types: A type modifier that requires explicit ordering
Date: Mon, 22 Nov 2021 21:38:26 +0000
Message-ID: <147052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147052
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some options are sensitive to the order of definitions. In some cases this is somewhat acceptable, such as when constructing a `PATH` from packages that are known not to collide. In others it is certainly not, such as ACLs or the ordering of overlays. For these latter cases, we could introduce a type modifier similar to `types.uniq`, but which does allow multiple definitions as long as they declare an explicit ordering with `lib.mkBefore`/`mkAfter`.

Alternatives:
 - _ban all lists_: this is generally the preferred solution, but isn't always realistic or significantly beneficial
 - _posets and toposort_: partial orderings are great, but error prone when written by humans. Did you really write down all dependencies? Is it even realistic to capture all of the necessary ordering when you're adding items in different modules?

Even if it's currently a somewhat benign form of nondeterminism that eventually decides the ordering, it is still nondeterminism and we need all the good tools to make configs predictable. Specifying an explicit ordering using numbers is probably one of them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147052
