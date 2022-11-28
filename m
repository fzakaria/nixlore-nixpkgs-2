From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Mon, 28 Nov 2022 17:53:06 +0000
Message-ID: <199851.c1329511747@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1329511747
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Quicklisp lists dependencies of systems in its own system list file. These are autogenerate from the package content, but also these are just hints. If the deps end up wrong… nothing noticeable happens, because there are hooks inserted into ASDF to fallback to just download the necessary tarball if it wasn't fetch as a listed dependency. So converting the dep list by looking at Quicklisp usually works, but it can fail while Quicklisp doesn't.
>
>I now understand what you mean, and I personally consider this an anti feature *if I'm using Nix*. If I'm just using QL, that's awesome. Just Do The Right Thing. But in Nix, and *especially* with flakes (and its flake.lock), I am taking explicit control of dependency management.

Well, the entire cursed magic in quicklispToNix is to let QL do its work and then extract deps in a Nix-friendly form.

>Now that I have more experience with adding a large number of packages, I must say it's not that much work. Some are tricky, most are straight-forward, once it's done it's done. Barring updates of course.

Work per package is much more than if you can get _most_ through a consistent source.

>*This is an experiment to discover what a Lisp-in-Nix system would look like, if QuickLisp didn’t exist. **I started with a `stdenv.mkDerivation` and worked my up from there.***

This looks like a simple misunderstanding of all the other infrastructure versions' relation to Quicklisp.

Like the real thing is your approach to the question of which-asd-file via deduplication. What you declare a difference is just a lack of a useful feature that can be added on top without changing your design.

>This is very hard to reconcile with ASDF, and basically impossible to reconcile with QuickLisp, because quicklisp doesn't have that kind of metadata, because quicklisp doesn't care.

Well we definitely don't want to run Quicklisp within Nix builds; we do need overrides after export from Quicklisp
