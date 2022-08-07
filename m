From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] go: drop ssl cert patch
Date: Sun, 07 Aug 2022 21:57:19 +0000
Message-ID: <185604.patch.3037acfc5014@nixpkgs.nixlore.dev>
In-Reply-To: <185604@nixpkgs.nixlore.dev>
References: <185604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185604/commits/3037acfc50148168c4fe161dbf847ef06a161c4e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`go` supports `SSL_CERT_FILE` which it set by the `cacert` shell hook
---
 pkgs/development/compilers/go/1.18.nix | 1 -
 pkgs/development/compilers/go/1.19.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index 364e562fbfc3..46443b5522d1 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation rec {
       inherit tzdata;
     })
     ./remove-tools-1.11.patch
-    ./ssl-cert-file-1.16.patch
     ./go_no_vendor_checks-1.16.patch
   ];
 
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index cd2685835efb..7484f2ba8884 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation rec {
       inherit tzdata;
     })
     ./remove-tools-1.11.patch
-    ./ssl-cert-file-1.16.patch
     ./go_no_vendor_checks-1.16.patch
   ];
 
