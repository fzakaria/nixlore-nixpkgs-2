From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Sat, 12 Nov 2022 13:12:33 +0000
Message-ID: <188354.rc1020759724@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc1020747033@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc1020747033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r1020759724
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -76,4 +76,48 @@ in
> [...]
> +  #   find ".+\\.h" ./src
> +  #
> +  # Returns:
> +  #  [ "./src/foo.h" ]
> +  find = pattern: dir: (builtins.filter
> +    (x: ((builtins.match pattern (toString x)) != null))
> +      (lib.filesystem.listFilesRecursive dir)
> +  );

Regular expressions are not a good match for file system queries.

Regular expressions, as a concept, are good for matching a language: parsing a sequence of symbols into a meaningful structure. Regular expressions as implemented are generally horrible even at this because they aren't capable of returning the structure nicely. `builtins.match` inherits this flaw. Now, the structure of paths is generally quite simple, so we don't even have to invoke the concept of regular expressions in order to understand paths.

Instead, the suggestion seems to be that we can treat paths as strings, but this is error prone, because strings aren't paths. A better idea would be to generalize the concept of regular expressions to work on paths instead of strings. This is possible, because paths are still sequences. For `builtins.match`, the type of symbol of the regular expression is a character, because strings are sequences of characters. For a path matching regular expression, the type of symbol is a string, or to be specific, a string without any `/` and excluding the string `".."` (as we're discussing the paths required to represent a plain file system tree, not any path). While regular expressions are often treated as matching symbols by equality, this is usually generalized in practice, such as with character classes. In the case of paths, the common methods for matching are usually either equality (e.g. `== "flake.nix"`) or file extensions (e.g. `hasSuffix ".nix"`), but a more general means of matching might come in handy at times. This could be a regular expression. Did we come full circle? No. This is a regular expression on path components, not on paths. So our shape is not a circle, but rather two layers of regular expression, matching the structure of its inputs: a _list_ of _list_ of character.

We don't have a stringly domain specific language for such regular expressions, and this is probably a good thing. Instead, such a regular expression could be represented in a structured way, an embedded language. This would resemble a (simple) parsing library.

Also, you did't seem to need it yourself.
