From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] Revert "ruby: enable O3 optimization"
Date: Mon, 27 Jun 2022 06:37:41 +0000
Message-ID: <179297.patch.fe8f468f0e9e@nixpkgs.nixlore.dev>
In-Reply-To: <179297@nixpkgs.nixlore.dev>
References: <179297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179297/commits/fe8f468f0e9e9d30a86cce3cfe556abf26bf1b44
X-GitHub-Login: vulpes2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 64e09fac3d6b74da210f6b09aeb947f9ba2e8f16.

This commit should go to staging first.
---
 pkgs/development/interpreters/ruby/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 4381e6b6ddd9..07349cf4f91d 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -137,10 +137,6 @@ let
           (lib.enableFeature docSupport "install-doc")
           (lib.withFeature jemallocSupport "jemalloc")
           (lib.withFeatureAs docSupport "ridir" "${placeholder "devdoc"}/share/ri")
-          # ruby enables -O3 for gcc, however our compiler hardening wrapper
-          # overrides that by enabling `-O2` which is the minimum optimization
-          # needed for `_FORTIFY_SOURCE`.
-        ] ++ lib.optional stdenv.cc.isGNU "CFLAGS=-O3" ++ [
         ] ++ ops stdenv.isDarwin [
           # on darwin, we have /usr/include/tk.h -- so the configure script detects
           # that tk is installed
