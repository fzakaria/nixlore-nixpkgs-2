From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] buildGoModule: add modvendorCopy
Date: Wed, 22 Jul 2020 06:20:24 +0000
Message-ID: <93624.patch.67eecd42452f@nixpkgs.nixlore.dev>
In-Reply-To: <93624@nixpkgs.nixlore.dev>
References: <93624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93624/commits/67eecd42452f1bfb08c032b62c06a3abba7c24db
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index a478871bd9ad..4b0507e1ce27 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -1,4 +1,4 @@
-{ go, cacert, git, lib, removeReferencesTo, stdenv }:
+{ go, cacert, git, modvendor, lib, removeReferencesTo, stdenv }:
 
 { name ? "${args'.pname}-${args'.version}"
 , src
@@ -21,6 +21,8 @@
 # Whether to delete the vendor folder supplied with the source.
 , deleteVendor ? false
 
+, modvendorCopy ? false
+
 , modSha256 ? null
 
 # We want parallel builds by default
@@ -88,6 +90,9 @@ let
         exit 10
       fi
       go mod vendor
+      if ${ lib.boolToString modvendorCopy }; then
+        ${modvendor}/bin/modvendor -copy="**/*.c **/*.cc **/*.cpp **/*.cxx **/*.h **/*.hh **/*.hpp **/*.hxx **/*.inc **/*.m **/*.proto **/*.s **/*.S **/*.swig **/*.swigcxx **/*.sx **/*.syso" -v
+      fi
       mkdir -p vendor
 
       runHook postBuild
