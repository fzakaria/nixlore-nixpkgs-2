From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Wed, 30 Nov 2022 19:15:51 +0000
Message-ID: <200718.c1332619530@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1332619530
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discussed this in a call with @roberth yesterday, we took [some notes](https://pad.lassul.us/s/fGyR6tuCs) and reached a decision on at least the API and general goals of such a library. The general conclusions are that:
- The library should only be for eval-time paths, not build-time or runtime paths
- The library should support absolute Nix paths but also relative path strings out of necessity
- The library should not change semantics of values, if you pass in a Nix path you should generally get a Nix path back
- The library should error on the safe side

And the API we decided on is:
- `join [ <elements> ]`
  - first element absolute Nix path value or relative path string
  - Other elements are relative string values
  - Returns the same data type as the first element
- `normalise`
  - Can take an absolute Nix path value, returning it right away (since Nix normalises path values already)
  - Can take a relative path string, normalisation is done in Nix code
- `subpathFromTo <from> <to>`

  - Takes two absolute Nix path values
  - Returns a normalised relative path string
  - Errors when `<to>` isn't a subpath of `<from>`
  - Name not fully decided, should mirror the next function
    - keep name `relativeTo` open for a version that would handle ".." like `relativeTo ./foo ./bar == "../bar"`
    - `path.stripPrefix ./. ./foo`
    - `path.removePrefix ./. ./foo`
    - `path.relativePathString ./. ./foo`
    - `path.relativePathTo ./. ./foo`
    - `path.relativePathStringTo ./. ./foo`
    - `path.subpathPathFromTo ./. ./foo`
    - `path.subpath { from = ./.; to = ./foo; }`
    - `path.subpathFromTo ./. ./foo`

- Something like `isSubpathFromTo`
  - Returns true only if `subpathFromTo` doesn't error
  - Should mirror `subpathFromTo`'s name, ideas:
    - `path.hasPrefix ./. ./foo`
    - `path.existsSubpathFromTo ./. ./foo`
    - `path.hasSubpathFromTo ./. ./foo`
    - `path.isSubpathFromTo ./. ./foo`
    - `path.isContainedIn ./. ./foo`
    - `path.isDescendent ./. ./foo`
    - `path.isDescendentOrSelf ./. ./foo`

I now implemented `join` and `normalise` in this PR. I also updated the design document a bit.

@roberth also suggested to write some high-level documentation for how to handle paths, including things like:
- eval time paths, sources
- building derivations
- paths in nixos configurations

This can be done in another PR
