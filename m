From: "yihuang" <yi.codeplayer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: check go.sum is up-to-date
Date: Thu, 08 Oct 2020 06:56:40 +0000
Message-ID: <100013.patch.05d7129dd13e@nixpkgs.nixlore.dev>
In-Reply-To: <100013@nixpkgs.nixlore.dev>
References: <100013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100013/commits/05d7129dd13e6c4533a18cd25adadf8ddb83619f
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 7db4992d1d61..ff59a2625e32 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -34,6 +34,9 @@
 # IE: programs coupled with the compiler
 , allowGoReference ? false
 
+# Verify go.sum is up-to-date (not modified by "go mod vendor")
+, checkGoSum ? false
+
 , meta ? {}
 
 , ... }@args':
@@ -100,7 +103,15 @@ let
         echo running vend to rewrite vendor folder
         ${vendCommand}
       else
+        if [ ${checkGoSum} == "true" ]; then
+          # verify go.sum is not modified (up-to-date)
+          GOSUM=$(sha256sum go.sum)
+        fi
         go mod vendor
+        if [ ${checkGoSum} == "true" && "$(sha256sum go.sum)" != "$GOSUM" ]; then
+          echo "go.sum is not up to date"
+          exit 10
+        fi
       fi
       mkdir -p vendor
 
