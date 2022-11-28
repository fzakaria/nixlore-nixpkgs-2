From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Mon, 28 Nov 2022 17:34:43 +0000
Message-ID: <199851.c1329480756@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1329480756
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quicklisp lists dependencies of systems in its own system list file. These are autogenerate from the package content, but also these are just hints. If the deps end up wrong… nothing noticeable happens, because there are hooks inserted into ASDF to fallback to just download the necessary tarball if it wasn't fetch as a listed dependency. So converting the dep list by looking at Quicklisp usually works, but it can fail while Quicklisp doesn't.

I now understand what you mean, and I personally consider this an anti feature *if I'm using Nix*. If I'm just using QL, that's awesome. Just Do The Right Thing. But in Nix, and *especially* with flakes (and its flake.lock), I am taking explicit control of dependency management.

Now that I have more experience with adding a large number of packages, I must say it's not that much work. Some are tricky, most are straight-forward, once it's done it's done. Barring updates of course.

> I mean, for various obvious reasons we already hae some lisp packages defined manually in each version of quicklisp-based tooling…

This sentence makes sense to me but I'm confused about the specific thread it appears in.

Maybe it will help if I quote the essence of this project here from the readme:

*This is an experiment to discover what a Lisp-in-Nix system would look like, if QuickLisp didn’t exist. **I started with a `stdenv.mkDerivation` and worked my up from there.***

I'm leaning hard into Nix & ASDFv3, and I noticed that Nix & ASDFv3 have some tricky incompatibilities which require very very careful management. Deduplication of dependencies is essential, including the same source multiple times is asking for trouble, and mangling .asd files (what I originally tried in NixOS/nixpkgs#196818) or inspecting them in any way, or trying to be smart about lisp code in any automated way, is fraught with peril and edge cases.

QuickLisp's effort in curating packages and finding updates is useful and can be used in a manual process to update the package tree in this project. But I have come to the conclusion it cannot be an entirely automated process, because QuickLisp (using ASDFv3) is happy to write cached .fasl files at will, in circular dependencies (of source, not of systems, this gets tricky but trust me or read this module's Nix source :)). That approach is fundamentally at odds with Nix, which has two constraints:

- don't write in /nix/store, iow don't write to dependencies
- don't write in your home dir

This is very hard to reconcile with ASDF, and basically impossible to reconcile with QuickLisp, because quicklisp doesn't have that kind of metadata, because quicklisp doesn't care.

For more details, please feel free to ask questions, or have a look through the source of this project, it has a lot of comments from my painful hours of debugging 🥲
