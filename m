From: "Bikal Lem" <315907+bikallem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] respect dontPatchShebangs variable
Date: Tue, 02 Nov 2021 11:19:29 +0000
Message-ID: <144228.patch.2f6737e717b3@nixpkgs.nixlore.dev>
In-Reply-To: <144228@nixpkgs.nixlore.dev>
References: <144228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144228/commits/2f6737e717b37acda943bc67e115354ef94cdc0a
X-GitHub-Login: bikallem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/opam/opam-shebangs.patch | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
index 72efec0a9105..ac82c07aa9b5 100644
--- a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
+++ b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
@@ -67,7 +67,7 @@ index 00000000..3ea84e2d
 +header() { echo "$1"; }
 +stopNest() { true; }
 +
-+fixupOutputHooks+=('if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then patchShebangs "$prefix"; fi')
++fixupOutputHooks+=('if [ -z "${dontPatchShebangs}" -a -e "$prefix" ]; then patchShebangs "$prefix"; fi')
 +
 +patchShebangs() {
 +    local dir="$1"
@@ -127,5 +127,3 @@ index 00000000..3ea84e2d
 +
 +    stopNest
 +}
-+
-+patchShebangs .
