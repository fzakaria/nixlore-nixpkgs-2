From: "William Carroll" <wpcarro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: prefer verbose output when NIX_DEBUG set
Date: Wed, 25 May 2022 17:12:46 +0000
Message-ID: <174557.patch.a33e33bc66a8@nixpkgs.nixlore.dev>
In-Reply-To: <174557@nixpkgs.nixlore.dev>
References: <174557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174557/commits/a33e33bc66a82951677330f9c893079dce3ebe33
X-GitHub-Login: wpcarro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The -v flag causes vendor to print the names of vendored modules and packages
> to standard error.

The `-v` flag helped me debug a `buildGoModule` derivation yesterday evening.
---
 pkgs/development/go-modules/generic/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 4dff2d82848d..d74e4efdf02b 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -109,7 +109,10 @@ let
       mkdir -p "''${GOPATH}/pkg/mod/cache/download"
       go mod download
     '' else ''
-      go mod vendor
+      if (( "''${NIX_DEBUG:-0}" >= 1 )); then
+        goModVendorFlags+=(-v)
+      fi
+      go mod vendor "''${goModVendorFlags[@]}"
     ''}
 
       mkdir -p vendor
