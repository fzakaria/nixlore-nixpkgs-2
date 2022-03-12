From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildDunePackage: Use dune 2 by default
Date: Sat, 12 Mar 2022 06:19:42 +0000
Message-ID: <163766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163766
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

~~If we use dune 2 when the ocaml version is >= 4.12 we unbreak some packages on newer OCaml versions.
The counter argument is that we might forget that dune 2 is used by default when testing the default OCaml.

Since this commit is controversial I broke it out of #162745~~

Changes the default of `buildDunePackage` so that it uses dune 2 by default.

I've been running the following to see if I introduce any regressions:
`find ./pkgs/development/ocaml-modules -maxdepth 1 -type d \( ! -name ocaml-modules \) -exec bash -c "./build.sh '{}'" \;`
where `build.sh` is this:
```sh
PACKAGE=$(basename "$1")

declare -A query_names=( \
    ["gmetadom"]="gdome2" \
    ["ansiterminal"]="ANSITerminal" \
    ["ocp-ocamlres"]="ocplib-ocamlres" \
    ["iso8601"]="ISO8601" \
    ["ocaml-lsp"]="ocaml-lsp-server" \
    ["ounit"]="ounit2" \
    ["pipebang"]="pa_pipebang" \
    ["reactivedata"]="reactiveData" \
    ["lablgtk"]="lablgtk2" \
    ["lablgtk-extras"]="lablgtk2-extras" \
    ["ocurl"]="curl" \
    ["tcslib"]="TCSLib" \
    ["frontc"]="FrontC" \
    ["piqi"]="piqilib" \
    ["elina"]="elina" \
    ["mlgmpidl"]="gmp" \
    ["ocaml_pcre"]="pcre" \
    ["ocaml_expat"]="expat" \
    ["piqi-ocaml"]="piqi" \
)


get_query_name () {
    if [ "${query_names[$1]+yes}" = "yes" ]; then
        echo "${query_names[$1]}"
    else
        echo "$1"
    fi
}

QUERY_NAME=$(get_query_name $PACKAGE)

echo "$PACKAGE"
echo "$QUERY_NAME"

{
echo "4.07 - $PACKAGE";
nix-shell -I nixpkgs=./default.nix \
    -p ocaml-ng.ocamlPackages_4_07.findlib \
    "ocaml-ng.ocamlPackages_4_07.$PACKAGE" \
    --run "echo \"query\" && ocamlfind query -r $QUERY_NAME";

echo "4.12 - $PACKAGE";
nix-shell -I nixpkgs=./default.nix \
    -p ocaml-ng.ocamlPackages_4_12.findlib \
    "ocaml-ng.ocamlPackages_4_12.$PACKAGE" \
    --run "echo \"query\" && ocamlfind query -r $QUERY_NAME";
} &> "./ocaml-logs/$PACKAGE.result.log"

```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163766
base-commit: 05fa1079a08a7d8745c4db963f126be3dc8fa353
