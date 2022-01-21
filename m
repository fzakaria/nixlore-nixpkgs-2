From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 21 Jan 2022 15:53:12 +0000
Message-ID: <155851.c1018632700@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1018632700
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There have been Quicklisp releases in the past with some more interesting problems in dependency data (which is where quicklisp-to-nix takes its motivation).

That's interesting. I only imported the QL releases 2021-12-30 and 2021-08-07  (that one had a bug with a missing dependency of `clml`). But the newer one removed quite some packages.

> Even now CCL doesn't build 100% of lispPackages. SBCL might be doable. Quicklisp is actually somewhat small, so running everything on SBCL will probably end up doable even locally. And as we monotonically grow the set of packages we grab, just maxing it would not be that much of a surprise…

Hmm you're right. I could actually try building the whole of QL locally using SBCL (Currently that's 4310 packages). Or maybe start with the subset that's in `lispPackages` currently to compare both implementations.

> Presumably, if you already grab the tarballs in the generator, you can as well unpack them and obtain the list of such systems, right?

That could be an option, but Quicklisp's [systems.txt](https://beta.quicklisp.org/dist/quicklisp/2021-12-30/systems.txt) already contains those systems in the third column. I just skipped them for now for lack of a better idea. On the other hand, with 2021-12-30, `nyxt` seems to have a dependency  on `iolib/pathname` that's undeclared in systems.txt. I have to check whether QL info even includes such systems in the dependencies column.

The problem for me was to somehow make slashy systems work with `load-system`. The reason that's problematic is:
1. There can only be one `foo` system in a unique `foo.asd` file
2. ASDF looks up `foo/<...>`'s in that same `foo.asd`

So in effect it "packs" a bunch of systems into a single `.asd` file, which is completely against what `nix-cl` understands.

There is the possiblity to simply always build every slashy subsystem of a system. But that could possibly add unnecessary dependencies in cases the slashy systems won't be used. Because real libraries use the `foo/bar` form, I don't see a possibility to generate some unique names from that either, unless patching ASDF itself. So maybe the "add slashy systems on an as-needed basis" approach is fine after all?
