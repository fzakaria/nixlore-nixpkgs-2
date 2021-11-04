From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Correctly joining `LD_LIBRARY_PATH` and similar bash variables throughout nixpkgs
Date: Thu, 04 Nov 2021 17:58:39 +0000
Message-ID: <144646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144646
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are places in nixpkgs where the pattern `LD_LIBRARY_PATH=somedir:$LD_LIBRARY_PATH` is used.

That is a security risk (see  [article](https://jdhao.github.io/2021/07/03/ld_library_path_empty_item/)).

This issue is about removing all such bad patterns from nixpkgs, for `LD_LIBRARY_PATH`, `PATH`, and potentially other variables.

###### Security risk explanation

If `$LD_LIBRARY_PATH` hasn't been set before (is undefined or the empty string), then the variable expansion will end in `...:`, thus having an empty entry on the right side.

Having an empty entry in it puts the _current directory_ onto `LD_LIBRARY_PATH` (e.g.  `somedir:` is the same as `somedir:.`) , thus loading `.so` files and executing code that the user may not wish to execute.

For example, loading downloaded `.so` files from the Internet in a directory the user `cd`d into.

###### Nixpkgs example

Here is one such case that even wraps a packaged program permanently with such a wrong `LD_LIBRARY_PATH`:

https://github.com/NixOS/nixpkgs/blob/164173d0fc914ec5f70b67cf1c8b2f03142cb7fc/pkgs/applications/office/jabref/default.nix#L53-L55

## Correct variable concatenation in plain shell

There are 2 standard **correct patterns** that prepend the separator `:` only if `LD_LIBRARY_PATH`, or any variable `V`, is not itself empty:

1. Conditionally expanding `:$V` (the combination of `:` and `$V`), from https://unix.stackexchange.com/questions/162891/append-to-path-like-variable-without-creating-leading-colon-if-unset:
   ```sh
   export V="somethingPrepended${V:+:${V}}"
   export LD_LIBRARY_PATH="somedir${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}"
   ```
2. Conditionally expanding just the `:`, as currently more common in nixpkgs ([example for appending here](https://github.com/NixOS/nixpkgs/blob/164173d0fc914ec5f70b67cf1c8b2f03142cb7fc/pkgs/development/libraries/silgraphite/graphite2.nix#L39)):
   ```sh
   export V="somethingPrepended${V:+:}${V}"
   export LD_LIBRARY_PATH="somedir${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
   ```

I personally think that both are quite unreadable, and easy to get wrong.

## Correct variable concatenation in nix bash scripts

Further, in nix multi-line string literals (`''`), escaping of `$` is needed, making it `''$`:

```nix
''
   export V="somethingPrepended''${V:+:''${V}}"
   export LD_LIBRARY_PATH="somedir''${LD_LIBRARY_PATH:+:''${LD_LIBRARY_PATH}}"

   export V="somethingPrepended''${V:+:}''${V}"
   export LD_LIBRARY_PATH="somedir''${LD_LIBRARY_PATH:+:}''$LD_LIBRARY_PATH"
''
```

The needed escaping makes it even more difficult to get it right, which probably contributes to this correct way not being used everywhere.

## What could be done to improve this?

One or multiple of the below:

* Provide a nix function that makes this easier (I suggest one below), and enforce it in reviews.
* Provide a shell function that makes this easier (similar to `substituteInPlace`).
* Enforce one of the above safe patterns in reviews (may be tough, as they are difficult to remember).
* Add a linter that can find such issues in reviews automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144646
