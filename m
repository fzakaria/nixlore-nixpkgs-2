From: "Phillip Cloud" <cpcloud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tensorflow-lite: use patch from upstream
Date: Fri, 11 Jun 2021 15:41:19 +0000
Message-ID: <126609.patch.89060e7083ad@nixpkgs.nixlore.dev>
In-Reply-To: <126609@nixpkgs.nixlore.dev>
References: <126609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126609/commits/89060e7083adbc3a62178834f90bda42270f23bc
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/tensorflow-lite/default.nix         | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
index d1907afdc4ee..f407303d9878 100644
--- a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
+++ b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
@@ -77,17 +77,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # TODO: replace these with the upstream patch as soon as
-    # https://github.com/tensorflow/tensorflow/pull/50240 is merged
+    # TODO: remove on the next version bump
     (fetchpatch {
       name = "include-schema-conversion-utils-source.patch";
-      url = "https://github.com/cpcloud/tensorflow/commit/5bf9c77ee994f1bc0b98a925f35dbaa3c7b3a11b.patch";
-      sha256 = "0m92c6ahy9pxs6pcrhfjk6lpkva650kv0ypyl7sykq4ghaycm4xk";
-    })
-    (fetchpatch {
-      name = "alphabetize-schema-sources.patch";
-      url = "https://github.com/cpcloud/tensorflow/commit/567e05a4582920ff0523615dcbe8ca4d325ce332.patch";
-      sha256 = "1yw011wxbqd3gvv58digmnidrbj3h4r6y9hnb6dgrrglpgb4yrps";
+      url = "https://github.com/tensorflow/tensorflow/commit/f3c4f4733692150fd6174f2cd16438cfaba2e5ab.patch";
+      sha256 = "0zx4hbz679kn79f30159rl1mq74dg45cvaawii0cyv48z472yy4k";
     })
   ];
 
