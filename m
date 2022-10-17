From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <stan.pitucha@envato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fsql: mark broken on darwin
Date: Mon, 17 Oct 2022 10:52:12 +0000
Message-ID: <196398.patch.eda4e2971d78@nixpkgs.nixlore.dev>
In-Reply-To: <196398@nixpkgs.nixlore.dev>
References: <196398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196398/commits/eda4e2971d78a38ccabc1fc48358f9838c27d996
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fsql/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fsql/default.nix b/pkgs/tools/misc/fsql/default.nix
index 49211f416d67..1e4b86994701 100644
--- a/pkgs/tools/misc/fsql/default.nix
+++ b/pkgs/tools/misc/fsql/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, stdenv, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "fsql";
@@ -20,6 +20,7 @@ buildGoModule rec {
     homepage = "https://github.com/kshvmdn/fsql";
     license = licenses.mit;
     maintainers = with maintainers; [ pSub ];
+    broken = stdenv.isDarwin; # old x/unix module, see https://github.com/kashav/fsql/issues/46
     platforms = platforms.unix;
   };
 }
