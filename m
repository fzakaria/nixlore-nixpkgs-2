From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sparse: 0.5.0 -> 0.6.3 and fixes
Date: Wed, 22 Sep 2021 15:30:31 +0000
Message-ID: <134638.rc714063970@nixpkgs.nixlore.dev>
In-Reply-To: <134638.patch.883874f5131c@nixpkgs.nixlore.dev>
References: <134638@nixpkgs.nixlore.dev> <134638.patch.883874f5131c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134638#discussion_r714063970
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/sparse/tests.nix b/pkgs/development/tools/analysis/sparse/tests.nix
> @@ -0,0 +1,16 @@
> [...]
> +  if [[ -z $(<output) ]]; then
> +    mv output $out
> +  else
> +    echo "Test build returned $ret"
> +    cat output
> +    exit 1
> +  fi
> +''

```suggestion
{ runCommand, gcc, sparse, writeText }:
let
  src = writeText "CODE.c" ''
    #include <stdio.h>
    #include <stddef.h>
    #include <stdlib.h>
    
    int main(int argc, char *argv[]) {
      return EXIT_SUCCESS;
    }
  '';
in
  runCommand "${sparse.pname}-tests" { buildInputs = [ gcc sparse ]; meta.timeout = 3; }
''
  set -eu
  ${sparse}/bin/cgcc ${src} > output 2>&1 || ret=$?
  if [[ -z $(<output) ]]; then
    mv output $out
  else
    echo "Test build returned $ret"
    cat output
    exit 1
  fi
''

```
+ remove trivial.c
