From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/38] reproducible-builds.sh: fatal: += not allowed in assignment
Date: Tue, 22 Jun 2021 01:33:11 +0000
Message-ID: <127736.patch.4f8fa7a24574@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736/commits/4f8fa7a2457434356a8a596c200bf59542226537
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

take in account undefined case
assign and export in separate step
https://github.com/koalaman/shellcheck/wiki/SC2155
---
 pkgs/build-support/setup-hooks/reproducible-builds.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/reproducible-builds.sh b/pkgs/build-support/setup-hooks/reproducible-builds.sh
index 5b01c213fe4a..29efd22d9051 100644
--- a/pkgs/build-support/setup-hooks/reproducible-builds.sh
+++ b/pkgs/build-support/setup-hooks/reproducible-builds.sh
@@ -1,9 +1,13 @@
+# shellcheck disable=SC2148
 # Use the last part of the out path as hash input for the build.
 # This should ensure that it is deterministic across rebuilds of the same
 # derivation and not easily collide with other builds.
 # We also truncate the hash so that it cannot cause reference cycles.
-export NIX_CFLAGS_COMPILE+=" -frandom-seed=$(
+# NIX_CFLAGS_COMPILE might not have been defined before
+NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
+    # shellcheck disable=SC2154
     outbase="${out##*/}"
     randomseed="${outbase:0:10}"
-    echo $randomseed
+    echo "$randomseed"
 )"
+export NIX_CFLAGS_COMPILE
