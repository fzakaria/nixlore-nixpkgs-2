From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sun, 03 Jul 2022 15:28:46 +0000
Message-ID: <177273.rc912502685@nixpkgs.nixlore.dev>
In-Reply-To: <177273.rc912490317@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev> <177273.rc912490317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#discussion_r912502685
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -39,11 +39,18 @@ rec {
> [...]
> +  escapeSystemdPath = let
> +    replacePrefix = p: r: s: (if (hasPrefix p s) then r + (removePrefix p s) else s);
> +    trim = s: removeSuffix "/" (removePrefix "/" s);
> +  in s:
> +    replaceChars ["/"] ["-"]
> +    (replacePrefix "." (strings.escapeC ["."] ".")
> +    (strings.escapeC (stringToCharacters " !\"#$%&'()*+,;<=>=@[\\]^`{|}~")
> +    (if s == "/" then s else trim (strings.normalizePath s))));

how about this, as a fix:
```diff
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -43,14 +43,15 @@ rec {
   # The rules are described in systemd.unit(5) as follows:
   # The escaping algorithm operates as follows: given a string, any "/" character is replaced by "-", and all other characters which are not ASCII alphanumerics, ":", "_" or "." are replaced by C-style "\x2d" escapes. In addition, "." is replaced with such a C-style escape when it would appear as the first character in the escaped string.
   # When the input qualifies as absolute file system path, this algorithm is extended slightly: the path to the root directory "/" is encoded as single dash "-". In addition, any leading, trailing or duplicate "/" characters are removed from the string before transformation. Example: /foo//bar/baz/ becomes "foo-bar-baz".
-  escapeSystemdPath = let
+  escapeSystemdPath = s: let
     replacePrefix = p: r: s: (if (hasPrefix p s) then r + (removePrefix p s) else s);
     trim = s: removeSuffix "/" (removePrefix "/" s);
-  in s:
+    normalizedPath = strings.normalizePath s;
+  in
     replaceChars ["/"] ["-"]
     (replacePrefix "." (strings.escapeC ["."] ".")
     (strings.escapeC (stringToCharacters " !\"#$%&'()*+,;<=>=@[\\]^`{|}~")
-    (if s == "/" then s else trim (strings.normalizePath s))));
+    (if normalizedPath == "/" then normalizedPath else trim normalizedPath)));
 
   # Quotes an argument for use in Exec* service lines.
   # systemd accepts "-quoted strings with escape sequences, toJSON produces
