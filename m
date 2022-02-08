From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "bootstrap-tools: disable iconv for the `hello` test"
Date: Tue, 08 Feb 2022 00:27:29 +0000
Message-ID: <158530.patch.3d79bf951ad3@nixpkgs.nixlore.dev>
In-Reply-To: <158530@nixpkgs.nixlore.dev>
References: <158530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158530/commits/3d79bf951ad37dacf84445c8a051a3506d37c4f1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f5227f0643c0475b16a9eb4e756d40cd663866cc.
---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 9bbdcbf81d5a..49f884cd8b3d 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -351,8 +351,7 @@ in rec {
 
       tar xvf ${hello.src}
       cd hello-*
-      # stdenv bootstrap tools ship a broken libiconv.dylib https://github.com/NixOS/nixpkgs/issues/158331
-      am_cv_func_iconv=no ./configure --prefix=$out
+      ./configure --prefix=$out
       make
       make install
 
