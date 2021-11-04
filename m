From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly joining `LD_LIBRARY_PATH` and similar bash variables throughout nixpkgs
Date: Thu, 04 Nov 2021 18:01:03 +0000
Message-ID: <144646.c961288201@nixpkgs.nixlore.dev>
In-Reply-To: <144646@nixpkgs.nixlore.dev>
References: <144646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144646#issuecomment-961288201
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my own usage, I've written this nix function as one possible implementation of the idea

> Provide a nix function that makes this easier (I suggest one below), and enforce it in reviews.

```nix
# Returns a bash string expression concat two values with a separator,
# skipping the separator if any of the values is empty or undefined.
# Based on https://unix.stackexchange.com/questions/162891/append-to-path-like-variable-without-creating-leading-colon-if-unset
# and then extended to both values.
#
# This is expecially useful for variables like LD_LIBRARY_PATH,
# where having a `stuff:` entry with one side of the `:` being empty
# will put the current directory onto that search path, making
# the running of commands extremely slow from e.g. networked dirs.
#
# The values are put into double-quotes (`""`) so they may contain
# shell variables that will be evaluated.
# The returned string is double-quoted.
#
# Example usage in a script:
#     ''
#       export LD_LIBRARY_PATH=${bashConcatWithSeparator "/my/path" ":" "$LD_LIBRARY_PATH"}
#     ''
#
# TODO: Replace if https://github.com/NixOS/nixpkgs/issues/144646 get solved.
bashConcatWithSeparator = left: separator: right:
  # Idea:
  #     1. Prepend each side with the separator.
  #     2. Join them.
  #     3. chop off separator's length from the front.
  #
  # Example:
  #     SEP=':'; JOINED="${A:+$SEP$A}${B:+$SEP$B}"; echo "${JOINED:${#SEP}}"
  #
  # Where:
  # * `${A:+$SEP$A}` returns ":$A" if `A` isn't empty, and empty string otherwise
  # * `${#SEP}` returns the length of `SEP`, e.g. `3`
  # * `${JOINED:3}` returns `JOINED` with 3 chars chopped off its front
  #
  # Exhaustive example:
  #     $ A=;  B=;  SEP=':'; JOINED="${A:+$SEP$A}${B:+$SEP$B}"; echo "${JOINED:${#SEP}}"
  #
  #     $ A=a; B=b; SEP=':'; JOINED="${A:+$SEP$A}${B:+$SEP$B}"; echo "${JOINED:${#SEP}}"
  #     a:b
  #     $ A=;  B=b; SEP=':'; JOINED="${A:+$SEP$A}${B:+$SEP$B}"; echo "${JOINED:${#SEP}}"
  #     b
  #     $ A=a; B=;  SEP=':'; JOINED="${A:+$SEP$A}${B:+$SEP$B}"; echo "${JOINED:${#SEP}}"
  #     a
  # Generate the string (including the returned quotes) like e.g.:
  #     "$(A="a"; B="b"; SEP=":"; JOINED="${A:+$SEP$A}${B:+$SEP$B}"; echo "${JOINED:${#SEP}}")"
  ''"$(A="${left}"; B="${right}"; SEP="${separator}"; JOINED="''${A:+$SEP$A}''${B:+$SEP$B}"; echo "''${JOINED:''${#SEP}}")"'';
```

As mentioned above, it is used like this:

```nix
''
  export LD_LIBRARY_PATH=${bashConcatWithSeparator "somedir" ":" "$LD_LIBRARY_PATH"}
''
```

and works for prepending (as above), and for appending:

```nix
''
  export LD_LIBRARY_PATH=${bashConcatWithSeparator "$LD_LIBRARY_PATH" ":" "somedir"}
''
```

I'd like some feedback on this function specifically (correctness review), and whether others could imagine to use this, or would prefer other solutions.
