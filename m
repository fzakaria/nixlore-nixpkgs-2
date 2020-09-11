From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjust all non-conforming package descriptions
Date: Fri, 11 Sep 2020 08:50:58 +0000
Message-ID: <97685.c690964299@nixpkgs.nixlore.dev>
In-Reply-To: <97685@nixpkgs.nixlore.dev>
References: <97685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97685#issuecomment-690964299
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a script I wrote to report this automatically;
Save it as `./maintainers/scripts/description-check.nix` and run
`nix-instantiate --strict --eval ./maintainers/scripts/description-check.nix --attr periodDesc` to list the packages whose descriptions end with a period.

`nix-instantiate --strict --eval ./maintainers/scripts/description-check.nix --attr prefixDescCaseInsen` to list the packages whose descriptions start with the package name (case insensitive)

`nix-instantiate --strict --eval ./maintainers/scripts/description-check.nix --attr prefixDescCaseSen` to list the packages whose descriptions start with the package name (case sensitive)

Note that there are some false positives with the prefix lists.

```nix
let
  pkgs = import ./../../default.nix {};

  safeEval = e: let result = builtins.tryEval e;
                in
                  if result.success
                  then result.value
                  else [ ];

  packagesWith = cond:
    pkgs.lib.concatLists (pkgs.lib.mapAttrsToList
      (name: pkg: safeEval
        (if pkgs.lib.isDerivation pkg && cond name pkg
         then [ name ]
         else [ ]))
      pkgs);

  hasDesc = pkg: builtins.hasAttr "description" pkg.meta;
  lastChar = x: builtins.substring (builtins.stringLength x - 1) (-1) x;
  report = desc: l:
    builtins.trace
      (pkgs.lib.concatStrings
        [ "There are "
          (builtins.toString (builtins.length l))
          " packages that "
          desc
          ".\n"
          (builtins.toString l)
        ])
      "";
in
{
  periodDesc =
    report "have a period at the end of their description"
      (packagesWith
        (name: pkg:
          if hasDesc pkg && builtins.stringLength pkg.meta.description != 0
          then lastChar pkg.meta.description == "."
          else false));
  prefixDescCaseInsen =
    report "start with the package name in the description (case insensitive)"
      (packagesWith
        (name: pkg:
          hasDesc pkg && pkgs.lib.hasPrefix (pkgs.lib.toLower name) (pkgs.lib.toLower pkg.meta.description)));
  prefixDescCaseSen =
    report "start with the package name in the description (case sensitive)"
      (packagesWith
        (name: pkg:
          hasDesc pkg && pkgs.lib.hasPrefix name pkg.meta.description));
}
```
