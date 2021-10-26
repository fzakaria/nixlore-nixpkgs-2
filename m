From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ocamlPackages.mrmime: init 0.5.0
Date: Tue, 26 Oct 2021 11:44:24 +0000
Message-ID: <142950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142950
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ocamlPackages.`mrmime`: init 0.5
  * ocamlPackages.`unstrctrd`: init 0.3
  * ocamlPackages.`prettym`: init 0.0.2
  * ocamlPackages.`rosetta`: init 0.3.0
    - ocamlPackages.`yuscii`: init 0.3.0
    - ocamlPackages.`uuuu`: init 0.2.0
    - ocamlPackages.`coin`: init 0.1.3

Pending:
* Package naming:
  IMO package naming should follow `opam` first. I can change it to whatever is decided. But I think we should strive for consistency. And right now we don't have it.
  Affecting:
  - mirage/coin
  - mirage/mrmime
  - mirage/rosetta
  - mirage/uuuu
  - mirage/yuscii

Notes:
* To test package versions:
```
NIX_PATH=$HOME/git/ nix-shell -p  \
    ocaml-ng.ocamlPackages_4_13.findlib \
    ocaml-ng.ocamlPackages_4_13.mrmime \
    ocaml-ng.ocamlPackages_4_13.prettym \
    ocaml-ng.ocamlPackages_4_13.unstrctrd \
    ocaml-ng.ocamlPackages_4_13.rosetta \
    ocaml-ng.ocamlPackages_4_13.coin \
    ocaml-ng.ocamlPackages_4_13.uuuu \
    ocaml-ng.ocamlPackages_4_13.yuscii \
    --run 'ocamlfind list' \
    | grep -e coin -e uuuu -e yuscii -e rosetta -e unstrctrd -e prettym -e mrmime
```
Result:
```
coin                (version: 0.1.3)
mrmime              (version: 0.5.0)
prettym             (version: 0.0.2)
rosetta             (version: 0.3.0)
unstrctrd           (version: 0.3)
unstrctrd.parser    (version: 0.3)
uuuu                (version: 0.2.0)
yuscii              (version: 0.3.0)
``` 

* nixpkgs-review pr 142950
```
7 packages built:
ocamlPackages.coin ocamlPackages.mrmime ocamlPackages.prettym ocamlPackages.rosetta ocamlPackages.unstrctrd ocamlPackages.uuuu ocamlPackages.yuscii
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142950
base-commit: 12bdbdd4d17dfe678b2812611b48bbff07e0e206
