From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.base_0_12: Add dune_1 to build inputs for dune.configurator
Date: Thu, 03 Mar 2022 16:09:05 +0000
Message-ID: <162636.c1058207268@nixpkgs.nixlore.dev>
In-Reply-To: <162636@nixpkgs.nixlore.dev>
References: <162636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162636#issuecomment-1058207268
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To find this I ran the following:
`find ./pkgs/development/ocaml-modules -maxdepth 1 -type d \( ! -name ocaml-modules \) -exec bash -c "./build.sh '{}'" \;` 
with `build.sh` as follows:
```sh
PACKAGE=$(basename "$1")

echo "$1"
echo "$PACKAGE"

{
echo "4.07 - $PACKAGE";
nix-shell -I nixpkgs=./default.nix \
    -p ocaml-ng.ocamlPackages_4_07.findlib \
    "ocaml-ng.ocamlPackages_4_07.$PACKAGE" \
    --run "echo \"query\" && ocamlfind query -r $PACKAGE";

echo "4.12 - $PACKAGE";
nix-shell -I nixpkgs=./default.nix \
    -p ocaml-ng.ocamlPackages_4_12.findlib \
    "ocaml-ng.ocamlPackages_4_12.$PACKAGE" \
    --run "echo \"query\" && ocamlfind query -r $PACKAGE";
} &> "./ocaml-logs/$PACKAGE.result.log"
```

There are probably smarter ways of doing this, but this is what I did at least.
Then you can grep for failures with `grep -rnw './ocaml-logs' -e 'configurator'` and `grep -rnw './ocaml-logs' -e 'ocamlfind: Package'`
