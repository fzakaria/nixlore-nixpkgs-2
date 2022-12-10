From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Sat, 10 Dec 2022 00:53:56 +0000
Message-ID: <205190.rc1044936046@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044936046
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +    => <error>
> +
> +  Type:
> +    subpath.normalise :: String -> String
> +  */
> +  subpath.normalise = path:
> +  assert validSubpathString path "lib.path.subpath.normalise: Argument ${pretty path} is not a valid subpath string";
> +    let components = splitSubpath path "lib.path.subpath.normalise: Argument ${path} can't be normalised";

This is not the nicest way to do it, but would make the long, detailed error message much easier to read.
```suggestion
  assert validSubpathString path "lib.path.subpath.normalise:\n  Argument ${pretty path} is not a valid subpath string";
    let components = splitSubpath path "lib.path.subpath.normalise:\n  Argument ${path} can't be normalised";
```
One could do the indentation more generically using some fancy helper and passing the error message "trace" around as a list:
```nix
with builtins;
with (import <nixpkgs/lib>).lists;
let
  repeat = n: str:
    if (n < 0) then throw "Number of repetitions must not be negative"
    else if n == 0 then ""
    else str + (repeat (n - 1) str)
  ;
  prefixTimesIndex = prefix: xs:
    let
      previous = prefixTimesIndex prefix (take (length (tail xs)) xs);
      end = (repeat (length (tail xs)) prefix) + (last xs);
    in
    if xs == [] then [] else previous ++ [ end ]
  ;
  indentRecursive = prefix: xs: concatStringsSep "\n" (prefixTimesIndex prefix xs);
in indentRecursive "-" [ "foo" "bar" "baz" "qux" ]
/* expected output:
foo
-bar
--baz
---qux
*/
```
