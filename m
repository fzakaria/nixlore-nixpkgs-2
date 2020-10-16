From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm: TODO: Update maintainers and add an update script
Date: Fri, 16 Oct 2020 13:42:56 +0000
Message-ID: <100725.c710055349@nixpkgs.nixlore.dev>
In-Reply-To: <100725@nixpkgs.nixlore.dev>
References: <100725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100725#issuecomment-710055349
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a way to update hashes:
``` shell
$ cat fix-wanted.awk
```
``` awk
# hash mismatch in fixed-output derivation '/nix/store/gkixca1c9jcqs0qwj0pns4gfkycjn117-Xlldb-11-init.tar.gz':
#   wanted: sha256:02gb3fbz09kyw8n71218v5v77ip559x3gqbcp8y3w6n3jpbryywa
#   got:    sha256:1cjsvyrq759hmp4cki2l2q62pdasqmjcpqkb5rdgx0rpmnrja1i2

# invoke `awk -f fix-wanted.awk -F: <mismatch-log>` > script.sh && sh script.sh
# or build like this: `nix-build -j8 -A llvmPackages_10 |& tee /dev/tty | awk -f fix-wanted.awk -F: | sh`

/wanted: / { wanted = $3 }
/got: / { got = $3; print "git grep", wanted, "|", "awk -F: '{print $1}' | xargs perl -pi -e s/"wanted"/"got"/g" }
```
and then I build like this:
``` shell
nix-build -j8 -A llvmPackages_11 --keep-going |& tee /dev/tty | awk -f fix-wanted.awk -F: | sh
```
The first build fails but the second try sees the updated hashes in the repo, so it passes.
