From: "davidscherer" <davidscherer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Sun, 28 Mar 2021 16:56:00 +0000
Message-ID: <112083.c808924133@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-808924133
X-GitHub-Login: davidscherer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled across this PR because I was looking for exactly this.  I am prototyping using Nix as a build system for C/C++ code (doing incremental builds by generating one derivation per object file using IFD, without make) and these combinators are an excellent fit for specifying source and include paths and then combining them.  Thanks for this work!

A few comments:

1. Missing paths don't seem to always generate errors when they should.  `extend (empty ./.) [ ./does-not-exist ]` gives an empty directory rather than an error, and I think it's important that it fails.
2. `extend` claims to accept SourceLike base but actually only accepts a Source.  For example `extend ./foo [ ./bar ]` gives "value is a path while a set was expected", but `extend (cleanSourceWith { src=./foo; }) [ ./bar ]` works as expected.  I think this is just because of a couple of stray references to `base` that should be `baseAttrs`.  I didn't audit other combinators for the same issue.
3. `exclude` with the same type signature as extend but subtracting the sets of files would be very useful (for excluding individual directories and files; for excluding files by suffix; for inverting regular expressions).  At the moment I think the only recourse for these is `filter`
4. Maybe `extend` should keep the name of the base?
5. I am not sure it is worth changing, but the lack of clean "top" and "bottom" members of Source and the consequent inability to union or intersect empty lists does hurt a little.  For example, below you will see an example where I map sourceFilesBySuffices over a (possibly empty) array of SourceLikes; the code isn't bad but it would be more elegant to apply sourceFilesBySuffices to the union/extension of all the sourcelikes.  I suppose you could make it so that union [] is a special "bottom" lacking a root or subpath, and make it an error to try to get an outPath for such a Source without first unioning it with something else.
6. I now want similar combinators for other things like link farms!
7. In order to make my use case work, I had to look at .origSrc and .subpath (easy, but I get the impression you prefer it to be encapsulated), and I had to write `getRelativePathFrom` (basically absolutePathComponentsBetween but willing to generate `..` components if its parameters already share a common root).  What I'm doing is probably a little different from the use cases you imagined for sources, but I will go into a little detail in case it gives you any ideas.  (Alternatively, you might just want to embrace Hyrum's Law and live with the idea that all the members of the Source type are interface.)

As I said, I'm attempting to build C++ source directly using Nix, replacing a Makefile, with the ability to rebuild incrementally (but with a fully reproducible result) when only some of the source has changed.  So you can do something like this:

```nix
buildCBinary {
    src = ./.;
    include_src = with lib.sources; [
        (empty ../.)  # The parent directory is an include directory, but no sources
        ./.
        ../common/include
        (extend (empty ../other_subsystem) [
            ../other_subsystem/shared_header.h
            ../other_subsystem/other_header.h
        ])
    ];
}
```

The entries in the include_src array are both grabbing source files and specifying the include path that will be handed to the compiler.  This is easier, less error prone, and more flexible than without sources.

Internally buildCBinary then further uses your combinators to filter and combine these into a single source directory:

```nix
all_src = extend
    (sourceFilesBySuffices src [ ".c" ".cpp" ".h" ".hpp" ".cc" ])
    (map (s: sourceFilesBySuffices s [".h" ".hpp"]) include_src);
```

So far I think this is all in line with your intended vision.  But in order to extract an include path from include_src, I need `getRelativePathFrom`:

```nix
all_include_dirs = lib.lists.unique
                ( map ( getRelativePathFrom all_src ) include_src );

# Returns a relative path such that path == src + (getRelativePathFrom src path)
# throws an error (via absolutePathComponentsBetween) if the *root* of path is not a prefix of src,
#   but getRelativePathFrom will generate ../ components if they are already siblings in the same root
#   (e.g. because src has already been extended with path)
getRelativePathFrom = src: path: 
    let
        clean_src = lib.sources.cleanSourceWith { src=src; };
        clean_path = lib.sources.cleanSourceWith { src=path; };
        relative_to_root = (lib.filesystem.absolutePathComponentsBetween clean_src.origSrc clean_path.origSrc) ++ clean_path.subpath;
        get_relative = a: b:
            if a == [] then b
            else if b != [] && builtins.head a == builtins.head b then get_relative (builtins.tail a) (builtins.tail b)
            else (map (_:"..") a) ++ b;
        relative_to_src = get_relative clean_src.subpath relative_to_root;
    in
        if relative_to_src!=[] then (lib.concatStringsSep "/" relative_to_src) else ".";
```

and maybe something like that should be in lib since it looks at .origSrc and .subpath.

Moreover, as I said I'm providing incremental builds.  I run the C preprocessor over each module in the source to produce dependency information files (at evaluation time!), then read those (using Import From Derivation) to generate one derivation per object file having just the dependencies it needs.  I can't give those derivations dependencies on the source path, because then everything will rebuild when any source file changes (instead of just the preprocessor step rebuilding, which fortunately is orders of magnitude faster).  Therefore I need to extract `all_src.origSrc` and `all_src.subpath` in order to convert relative paths in the dependency information (referring to files in the source outPath) to direct references to the original source files.

I'm not sure if there is something that could be added to the library to enable this that wouldn't boil down to exposing these.  (Of course, mere getters would still preserve some ability to change representations.)  A `getOriginalSourcePath = srclike: let src=toSourceAttributes srclike; in src.origSrc + (lib.concatStringsSep "/" ([""] ++ src.subpath))` together with getRelativePathFrom would serve my needs for .origSrc, but I would still need to look at subpath for similar reasons to why stdenv does.
