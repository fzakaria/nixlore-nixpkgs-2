From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new assert function: assertSubListOf
Date: Fri, 07 Jan 2022 12:59:31 +0000
Message-ID: <153740.c1007387867@nixpkgs.nixlore.dev>
In-Reply-To: <153740@nixpkgs.nixlore.dev>
References: <153740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153740#issuecomment-1007387867
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Do you think something like the following is more reasonable?

```nix
let
  checkSubList = name: given: valid:
    let
      unexpected = lib.subtractLists valid given;
    in
      lib.throwIfNot (unexpected == []) "unexpected ${name}: ${builtins.toString unexpected}; valid ones: ${builtins.toString valid}";
in
checkSubList "theme variants" themeVariants [ "default" "purple" "pink" "red" "orange" "yellow" "green" "teal" "blue" "all" ]
checkSubList "color variants" colorVariants [ "standard" "light" "dark" ]
checkSubList "size variants" sizeVariants [ "standard" "compact" ]
checkSubList "tweaks" tweaks [ "nord" "black" "midblack" "rimless" "normal" ]

stdenvNoCC.mkDerivation rec {
```

```console
$ nix-build --option sandbox true -K -E 'with import ./. {}; graphite-gtk-theme.override { themeVariants = ["red"]; tweaks = ["xiii" "midblack" "rimless" "normal" "bad"]; }'
error: unexpected tweaks: xiii bad; valid ones: nord black midblack rimless normal
```
