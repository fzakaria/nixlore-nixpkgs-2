From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sun, 15 Jan 2023 11:47:13 +0000
Message-ID: <210786.c1383128698@nixpkgs.nixlore.dev>
In-Reply-To: <210786@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#issuecomment-1383128698
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just for the fun of it we tried to make this a pure nix expression that checks sortednedd and tell you where things should be if they're misplaced, with the option to generate a list of sed commands that (kinda) sort the file instead:
```nix
with builtins;

let
  maintainers = import ./maintainers/maintainer-list.nix;
  toLower = replaceStrings
    [ "A" "B" "C" "D" "E" "F" "G" "H" "I" "J" "K" "L" "M" "N" "O" "P" "Q" "R" "S" "T" "U" "V" "W" "X" "Y" "Z" ]
    [ "a" "b" "c" "d" "e" "f" "g" "h" "i" "j" "k" "l" "m" "n" "o" "p" "q" "r" "s" "t" "u" "v" "w" "x" "y" "z" ];
  simplify = replaceStrings [ "-" "_" ] [ "" "" ];
  compare = a: b: simplify (toLower a) < simplify (toLower b);
  namesSorted =
    sort
      (a: b: a.key < b.key)
      (map
        (n: let pos = unsafeGetAttrPos n maintainers;
            in assert pos == null -> throw "maintainers entry ${n} is malformed";
              { name = n; line = pos.line; key = toLower (simplify n); })
        (attrNames maintainers));
  before = { name, line, key }:
    foldl'
      (acc: n: if n.key < key && (acc == null || n.key > acc.key) then n else acc)
      null
      namesSorted;
  errors = foldl' add 0
    (map
      (i: let a = elemAt namesSorted i;
              b = elemAt namesSorted (i + 1);
              lim = let t = before a; in if t == null then "the initial {" else t.name;
          in if a.line >= b.line
             then trace
               ("maintainer ${a.name} (line ${toString a.line}) should be listed "
                + "after ${lim}, not after ${b.name} (line ${toString b.line})")
               1
             else 0)
      (genList (i: i) (length namesSorted - 1)));
in
assert errors == 0; "all good!"

# generate edit commands to sort the list.
# may everything following the last current entry (closing } ff) in the wrong place
# concatStringsSep
#   "\n"
#   (let first = foldl' (acc: n: if n.line < acc then n.line else acc) 999999999 namesSorted;
#        commands = map
#          (i: let e = elemAt namesSorted i;
#                  begin = foldl'
#                    (acc: n: if n.line < e.line && n.line > acc then n.line else acc)
#                    1
#                    namesSorted;
#                  end =
#                    foldl' (acc: n: if n.line > e.line && n.line < acc then n.line else acc)
#                      999999999
#                      namesSorted;
#              in "${toString e.line},${toString (end - 1)} p")
#          (genList (i: i) (length namesSorted));
#    in map
#      (c: "sed -ne '${c}' maintainers/maintainer-list.nix")
#      ([ "1,${toString (first - 1)} p" ] ++ commands))
```
losing comments does sound like a good argument against automatic reformatting. maintainer additions are rare enough that it's probably sufficient to diagnose incorrect placement and leave the actual sorting to sapients.
