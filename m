From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utils.escapeSystemdPath: actually try to implement the specification
Date: Sat, 11 Jun 2022 15:38:14 +0000
Message-ID: <176115.rc895038824@nixpkgs.nixlore.dev>
In-Reply-To: <176115.patch.d39a9949b069@nixpkgs.nixlore.dev>
References: <176115@nixpkgs.nixlore.dev> <176115.patch.d39a9949b069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176115#discussion_r895038824
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -39,11 +39,17 @@ rec {
> [...]
> +  # The escaping algorithm operates as follows: given a string, any "/" character is replaced by "-", and all other characters which are not ASCII alphanumerics, ":", "_" or "." are replaced by C-style "\x2d" escapes. In addition, "." is replaced with such a C-style escape when it would appear as the first character in the escaped string.
> +  # When the input qualifies as absolute file system path, this algorithm is extended slightly: the path to the root directory "/" is encoded as single dash "-". In addition, any leading, trailing or duplicate "/" characters are removed from the string before transformation. Example: /foo//bar/baz/ becomes "foo-bar-baz".
>    escapeSystemdPath = s:
>     replaceChars ["/" "-" " "] ["-" "\\x2d" "\\x20"]
> -   (removePrefix "/" s);
> +     (if s == "/"
> +      then s
> +      else removeSuffix "/" (removePrefix "/"

I wonder whether it's relevant to optimize the `removeSuffix α (removePrefix α S)` call into a `trim α S` which might be faster?
