From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new assert function: assertSubListOf
Date: Fri, 07 Jan 2022 13:52:23 +0000
Message-ID: <153740.c1007423367@nixpkgs.nixlore.dev>
In-Reply-To: <153740@nixpkgs.nixlore.dev>
References: <153740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153740#issuecomment-1007423367
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth And now, is it better?

```nix
let
  pname = "graphite-gtk-theme";
  checkSubList = name: given: valid:
    let
      unexpected = lib.subtractLists valid given;
    in
      lib.throwIfNot (unexpected == [])
        "${name}: ${builtins.concatStringsSep ", " (builtins.map builtins.toString unexpected)} unexpected; valid ones: ${builtins.concatStringsSep ", " (builtins.map builtins.toString valid)}";
in
checkSubList "${pname}: theme variants" themeVariants [ "default" "purple" "pink" "red" "orange" "yellow" "green" "teal" "blue" "all" ]
checkSubList "${pname}: color variants" colorVariants [ "standard" "light" "dark" ]
checkSubList "${pname}: size variants" sizeVariants [ "standard" "compact" ]
checkSubList "${pname}: tweaks" tweaks [ "nord" "black" "midblack" "rimless" "normal" ]

stdenvNoCC.mkDerivation rec {
  inherit pname;
```

```console
$ nix-build --option sandbox true -K -E 'with import ./. {}; graphite-gtk-theme.override { themeVariants = ["red"]; tweaks = ["xiii" "midblack" "rimless" "normal" "bad"]; }'
error: graphite-gtk-theme: tweaks: xiii, bad unexpected; valid ones: nord, black, midblack, rimless, normal
```
