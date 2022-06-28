From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release-cross.nix: fix cross bootstrap tools eval
Date: Tue, 28 Jun 2022 21:36:31 +0000
Message-ID: <176901.c1169275572@nixpkgs.nixlore.dev>
In-Reply-To: <176901@nixpkgs.nixlore.dev>
References: <176901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176901#issuecomment-1169275572
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs: pkgs.targetPackages` is the correct right inverse

I think that's the [*left* inverse](https://en.wikipedia.org/wiki/Left_inverse_function#Left_inverses) of `pkgs: pkgs.buildPackages`.

> so e.g. `pkgsCross.${x}.pkgsCross.${x} == pkgsCross.${x}`

Oh wow, yes, that is gross.  And unexpected.

> Nix can share eval work for attributes, but doesn't memoize functions.

Hrm, I thought it did.  I guess this changed?  From edolstra's thesis, section 4.4:

> *maximal sharing:* if two terms are syntactically equal, then they occupy the same location in memory. ... Maximal sharing is implemented through a hash table.  Whenever a new term is created, the term is looked up in the hash table.  If the term already exists, the address of the term obtained from the hash table is returned.

I think the LISP people call this "[hash consing](https://en.wikipedia.org/wiki/Hash_consing)".
