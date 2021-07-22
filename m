From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.ini: Introduce `listToValue` argument
Date: Thu, 22 Jul 2021 21:19:02 +0000
Message-ID: <121613.c885241996@nixpkgs.nixlore.dev>
In-Reply-To: <121613@nixpkgs.nixlore.dev>
References: <121613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121613#issuecomment-885241996
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When values are passed through the module system, somehow everything becomes a list. The end result is confusing:

```nix
let
  pkgs = import ./. {};
  lib = pkgs.lib;

  format = pkgs.formats.ini {
    listToValue = l: lib.concatMapStrings (s: "\n  [list element] ${lib.generators.mkValueStringDefault {} s}") l;
  };

  original = {
    foo = {
      a = "I'm a string";
      b = [
        "and I'm a list"
      ];
    };
  };

  eval = lib.evalModules {
    modules = [
      {
        options = {
          ini = lib.mkOption {
            type = format.type;
          };
        };
        config = {
          ini = original;
        };
      }
    ];
  };
in {
  correct = format.generate "correct.ini" original;
  incorrect = format.generate "incorrect.ini" eval.config.ini;
}
```

`correct.ini`:
```ini
[foo]
a=I'm a string
b=
  [list element] and I'm a list
```

`incorrect.ini`:
```
[foo]
a=
  [list element] I'm a string
b=
  [list element] and I'm a list

```
