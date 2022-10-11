From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Tue, 11 Oct 2022 19:54:42 +0000
Message-ID: <112083.r1137855532@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#pullrequestreview-1137855532
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Taking a closer look at the PR, the biggest problem is how hard it is to understand what the functions `extend`, `empty`, `focusAt`, `cutAt`, `getOriginalFocusPath`, `getSubpath` and `reparent` do. It's neither obvious from the name or their documentation. I'm also not understanding use cases for these, when would I want to use one or the other? I'm giving this a better try here:

## An overview of the functions

The core concept of this PR is that it works with two anchor points of filtered sources:
- root anchor: The root of the store path import, only files under this anchor can be included in the filter
- subpath anchor: The subpath of the root anchor where the filtered source is pointing to. This is what the filtered source evaluates to with `"${source}"` or `source.outPath`

I'm going to use a new notation for a filtered source, where `//` indicates the root anchor:
```nix
/my/project//some/subpath/
            ^            ^
    root anchor      subpath anchor

# When imported into the store:
/nix/store/<hash>-<name>/some/subpath/
```
Using this format, we can explain better what individual functions do to these two anchors and the filtering. Note that these examples are only illustrative, this is not an exact description.
- `focusAt`: Sets the subpath anchor without changing the filtering:
  ```nix
  focusAt ./some /my/project//some/subpath
  -> /my/project//some

  focusAt ./some/subpath/foo /my/project//some/subpath
  -> /my/project//some/subpath/foo
  ```
- `cutAt`: Moves the root anchor down, preventing imports of files outside of the new root:
  ```nix
  cutAt ./some /my/project//some/subpath
  -> /my/project/some//subpath
  ```
- `reparent`: Moves the root anchor up, without adding any new files:
  ```nix
  reparent /my /my/project//some/subpath
  -> /my//project/some/subpath
  ```
- `extend`: Adds new files, moves the root anchor up if necessary:
  ```nix
  extend /my/project//some/subpath [ /my/otherproject/some/file ]
  -> /my//project/some/subpath
  ```
- `empty`: Returns a filtered source with a specific root anchor, but with all files filtered out:
  ```nix
  empty /my/project
  -> /my/project//
  ```
- `getOriginalFocusPath`: Returns the subpath anchor:
  ```nix
  getOriginalFocusPath /my/project//some/subpath
  -> /my/project/some/subpath
  ```
- `getSubpath`: Returns the subpath anchor relative to the root anchor. This is what gets appended to the store path result of the underlying `builtins.filterSource` call:
  ```nix
  getSubpath /my/project//some/subpath
  -> some/subpath
  ```
- `.origSrc` (not really exposed): Returns the root anchor. This is the `src` argument to the underlying `builtins.filterSource` call:
  ```nix
  (/my/project//some/subpath).origSrc
  -> /my/project
  ```
## An alternative model

While I think above gives a nice overview of these functions and potentially makes it easier to give them better names, I'd also like to propose a hopefully simpler to understand alternative set of functions. Notably omitting:
- A way to move the root anchor up (`reparent`, part of `extend`). Users should declare the root anchor manually. This is what everybody is used to already and should only be necessary once per project repository.
- An identity source (`empty`), because it's not necessary if the API is designed to take lists of sources.

- `union :: Path -> ListOf SourceLike -> SourceLike`: Filters a path to only include the directories/files from the given list. It throws an error if any items have a subpath set. This is a simpler `extend`.
- `setSubpath :: Path -> SourceLike -> SourceLike`: Sets the subpath, like doing appending or removing `/path/entries` to the source path, essentially path manipulation. We just can't use `dirOf` and `+` because those don't propagate the filtering function. This is the same as the previous `focusAt`. Note that a `getSubpath` is needed too.
- `limitToSubpath :: SourceLike -> SourceLike`: Limits the files that get imported into the store to the the ones under the subpath set with `setSubpath`, the result has an empty `subpath`. This is like reimporting the path the source is pointing at. This is a simpler `cutAt`.
- Functions to get the `

Notably I think these are easier to separate: `union` can be introduced in one PR, `setSubpath` along with the `mkDerivation` change in another, and `limitToSubpath` in another one (though it depends on `setSubpath`)
