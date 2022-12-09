From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:59:40 +0000
Message-ID: <205190.rc1044334650@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1043858919@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1043858919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044334650
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +
> +
> +### Parents
> +[parents]: #parents
> +
> +Context: Relative paths can have `..` components, which refer to the parent directory
> +
> +Decision: `..` path components in relative paths are not supported, nor as inputs nor as outputs.

I'm not super excited about inventing a new term, because "subpath" without further context means the same as "substring", but for paths. Subpaths of "foo/bar/baz" could as well be "foo/bar" or "bar". One Java library [appears to work that way](https://docs.oracle.com/javase/7/docs/api/java/nio/file/Path.html) (search for `subpath`, no anchors there).

The Wiktionary article [subpath](https://en.wiktionary.org/wiki/subpath) supports your definition, but that is the only evidence I could find, and it's pretty weak: someone just wrote that for unknown reasons. The other one is some [kubernetes configuration parameter](https://kubernetes.io/docs/concepts/storage/volumes/#using-subpath), but I wouldn't bet too much on that either.

I know, because of that conflation of paths and file system trees it sounds reasonable to assume that subpaths refer to subdirectories.

Also I agree that the distinction against fully relative paths should be made in terminology, and since I don't have a better proposal, "subpath" is probably fine. And I strongly support defining these terms up-front.

Maybe we can still come up with something less ambiguous before we merge.
