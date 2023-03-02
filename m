From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strings: add escapeQuery for url encoding
Date: Thu, 02 Mar 2023 22:25:02 +0000
Message-ID: <219235.rc1123798867@nixpkgs.nixlore.dev>
In-Reply-To: <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
References: <219235@nixpkgs.nixlore.dev> <219235.patch.7089294f1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219235#discussion_r1123798867
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -355,6 +355,21 @@ rec {
> [...]
> +       escapeQuery "foo bar"
> +       => "foo%20bar"
> +  */
> +  escapeQuery = s:
> +    let
> +      list = [ "!" "#" "$" "&" "'" "(" ")" "*" "+" "," "/" ";" "=" "?" "@" "[" "]" " " "%" "." "<" ">" "\\" "^" "_" "`" "{" "|" "}" "~" ];
> +    in
> +      replaceStrings list (map (c: "%${lib.toHexString (charToInt c)}") list) s;

```suggestion
  escapeURL = let
    unreserved = [ "A" "B" "C" "D" "E" "F" "G" "H" "I" "J" "K" "L" "M" "N" "O" "P" "Q" "R" "S" "T" "U" "V" "W" "X" "Y" "Z" "a" "b" "c" "d" "e" "f" "g" "h" "i" "j" "k" "l" "m" "n" "o" "p" "q" "r" "s" "t" "u" "v" "w" "x" "y" "z" "0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "-" "_" "." "~" ];
    escaped = builtins.removeAttrs asciiTable unreserved;
  in replaceStrings (builtins.attrNames escaped) (lib.mapAttrsToList (_: c: "%${lib.toHexString c}") escaped);
```

(where `asciiTable` is the binding from `charToInt`, moved to the top of the file)

Escape all known ASCII characters that *aren't* in the unreserved set. This is less error-prone than listing the disallowed characters. Note that `.`, `_` and `~` are unreserved.

Note that in theory non-ASCII characters should be encoded as well (all bytes not in the unreserved set, really), but Nix makes this hard so this is fine.

About the name: I suggest `escapeURL` since this is not specific to query strings, it can be used to encode any string meant to be included in a URL.
