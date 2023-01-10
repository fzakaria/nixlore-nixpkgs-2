From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: disable tests which fail in the sandbox (no uid==1000)
Date: Tue, 10 Jan 2023 21:38:54 +0000
Message-ID: <210111.patch.a6d656833833@nixpkgs.nixlore.dev>
In-Reply-To: <210111@nixpkgs.nixlore.dev>
References: <210111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210111/commits/a6d6568338335184e339efe2a5f7d6a8da9cd8c2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several coreutils tests assume there exists a user with uid=1000.
We need to disable these tests in the sandbox.
---
 pkgs/tools/misc/coreutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index a89621e8fe5f..256205ecc1e2 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -70,6 +70,11 @@ stdenv.mkDerivation rec {
     for f in ./tests/chgrp/{basic.sh,recurse.sh,default-no-deref.sh,no-x.sh,posix-H.sh}; do
       sed '2i echo Skipping chgrp && exit 77' -i "$f"
     done
+    for f in ./tests/id/{uid.sh,zero.sh}; do
+      sed '2i echo Skipping tests/id && exit 77' -i "$f"
+    done
+    sed '2i echo Skipping tests/misc && exit 77' -i "tests/misc/help-version.sh"
+    sed '2i echo Skipping chown && exit 77' -i "tests/chown/separator.sh"
     for f in gnulib-tests/{test-chown.c,test-fchownat.c,test-lchown.c}; do
       echo "int main() { return 77; }" > "$f"
     done
