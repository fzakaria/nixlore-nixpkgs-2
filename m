From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] igraph: Only build and test x86_64-linux.
Date: Thu, 25 Jun 2020 08:36:12 +0000
Message-ID: <91473.patch.dd284b9758ab@nixpkgs.nixlore.dev>
In-Reply-To: <91473@nixpkgs.nixlore.dev>
References: <91473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91473/commits/dd284b9758abf0251b334549aacb819a0a137492
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux tests fail on the community builder, so don't build there
until we have more evidence that failing tests are not a problem.
---
 pkgs/development/libraries/igraph/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
index 6b6924b7d415..7f494e8bddc1 100644
--- a/pkgs/development/libraries/igraph/default.nix
+++ b/pkgs/development/libraries/igraph/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
     description = "The network analysis package";
     homepage = "https://igraph.org/";
     license = lib.licenses.gpl2;
+    # NB: Known to fail tests on aarch64.
+    platforms = [ "x86_64-linux" ];
     maintainers = [ lib.maintainers.MostAwesomeDude ];
   };
 }
