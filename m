From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages:_stdenv.lib_=E2=86=92_lib?=
Date: Tue, 12 Jan 2021 12:02:40 +0000
Message-ID: <109017.c758611619@nixpkgs.nixlore.dev>
In-Reply-To: <109017@nixpkgs.nixlore.dev>
References: <109017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109017#issuecomment-758611619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg found no further eval errors.

I also evaluated `ocamlPackages` manually with this (crude) script refusing no evaluation errors (except errors about incompatibilities which are expected):
```bash
#!/usr/bin/env nix-shell
#! nix-shell -i bash -p jq

if test -z "$1"; then
  echo "Usage: $1 NIXPKGS [ocamlPackages set]"
  exit 1
fi

NIXPKGS=$1
shift

SET="ocaml-ng.$1"

if test -z "$1"; then
  SET="ocamlPackages"
fi

expr="$(mktemp --suffix=.nix)"

cat > "$expr" <<EOF
let
  pkgs = import $NIXPKGS {};
in
  builtins.toJSON (builtins.attrNames pkgs.$SET)
EOF

nix eval --raw "(import $expr)" | jq .[] | while read pkg; do
  echo -n $pkg: 
  nix-instantiate -A $SET.$pkg --indirect --add-root "$TMPDIR/tmp-ocaml-drv"
  rm "$TMPDIR/tmp-ocaml-drv"
done

rm "$expr"
```
