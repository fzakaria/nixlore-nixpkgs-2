From: "Matthew Mazzanti" <matthew.mazzanti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnutls: Fix failing patch for Aarch32
Date: Sat, 20 Mar 2021 19:01:15 +0000
Message-ID: <117051.patch.2427f88bb250@nixpkgs.nixlore.dev>
In-Reply-To: <117051@nixpkgs.nixlore.dev>
References: <117051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117051/commits/2427f88bb2508b6cf1a84ad62e154d6a64301f16
X-GitHub-Login: matthewmazzanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A patch for tests that fail on arm has been upstreamed, and is no longer
needed. I have gated this behind a lib.versionOlder to allow the build.
---
 pkgs/development/libraries/gnutls/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
index e97630871a91..ca5e789ef1a8 100644
--- a/pkgs/development/libraries/gnutls/default.nix
+++ b/pkgs/development/libraries/gnutls/default.nix
@@ -37,7 +37,8 @@ stdenv.mkDerivation {
     ++ lib.optional (isDarwin && !withSecurity) ./no-security-framework.patch
     # fix gnulib tests on 32-bit ARM. Included on gnutls master.
     # https://lists.gnu.org/r/bug-gnulib/2020-08/msg00225.html
-    ++ lib.optional stdenv.hostPlatform.isAarch32 ./fix-gnulib-tests-arm.patch;
+    # As of version > 3.7, this is included upstream, and patch fails
+    ++ lib.optional (stdenv.hostPlatform.isAarch32 && lib.versionOlder version "3.7") ./fix-gnulib-tests-arm.patch;
 
   # Skip some tests:
   #  - pkg-config: building against the result won't work before installing (3.5.11)
