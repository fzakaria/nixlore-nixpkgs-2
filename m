From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 27 Sep 2023 21:00:23 +0000
Message-ID: <256417.rc1339209800@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.5bbe67bf67b5@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.5bbe67bf67b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339209800
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -203,22 +210,22 @@ rec {
> [...]
>        This speeds up the source filter function
>  
>      Note that this function is strict, it evaluates the entire tree
>  
>      Type: Path -> filesetTree -> filesetTree
>    */
> -  _simplifyTree = path: tree:
> +  _normaliseTreeFilter = path: tree:

As noted in an earlier iteration, this is inlining a general tree traversal. Now that we have two use cases for it, why not making that explicit?


```nix
# each predicate and map in the destructured argument takes a list of attribute sets that encode the internal file system tree representation.
_treeTraverse =
  { isDirectory, mapFile
  , isEmpty, mapEmpty
  , isComplete, mapComplete
  , isExcluded, mapExcluded
  }@params:
  path: tree:
let
  node = { inherit path tree subtrees; };
  subtrees = mapAttrs (name: _treeTraverse params (path + "/${name}")) entries;
  entries = _directoryEntries path tree;
in
if isDirectory node then
  if isEmpty node
    then mapEmpty node
  else if isComplete node
    then mapComplete node
  else if isExcluded node
    then mapExcluded node
  else
    node.subtrees
else
  mapFile node;

_normaliseTreeFilter = path: tree:
  _treeTraverse rec {
    isDirectory = node: node.tree == "directory" || isAttrs node.tree;
    mapFile = node: node.tree;
    isEmpty = node: all isNull (attrValues node.subtrees);
    mapEmpty = _: null;
    isComplete = node: all isString (attrValues node.subtrees);
    mapComplete = _: "directory";
    isExcluded = isEmpty;
    mapExcluded = mapEmpty;
  } path tree;

_normaliseTreeMinimal = path: tree:
  _treeTraverse {
    isDirectory = node: node.tree == "directory" || isAttrs node.tree;
    mapFile = node: node.tree;
    isEmpty =  node: all (v: v == "emptyDir") (attrValues node.subtrees);
    mapEmpty = _: "emptyDir";
    isComplete = node: node.tree == "directory" || all isString (attrValues node.subtrees);
    mapComplete = _: "directory";
    isExcluded = node: all (v: isNull v || v == "emptyDir") (attrValues node.subtrees);
    mapExcluded = _: null;
  } path tree;
```

Thanks to your awesome test coverage, this was quick to get from a sketch to working code!
