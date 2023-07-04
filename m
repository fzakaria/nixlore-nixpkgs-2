From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passage: fix getopt path on darwin
Date: Tue, 04 Jul 2023 10:29:19 +0000
Message-ID: <241457.patch.07f072968ca1@nixpkgs.nixlore.dev>
In-Reply-To: <241457@nixpkgs.nixlore.dev>
References: <241457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241457/commits/07f072968ca17e9e5f018a9b2042be5f2b582662
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure what was wrong about the former approach tbh, but
the difference is that this patch actually replaces the placeholder
in the patch and builds a working executable on my m2 macbook air.
---
 pkgs/tools/security/passage/darwin-getopt-path.patch | 2 +-
 pkgs/tools/security/passage/default.nix              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/passage/darwin-getopt-path.patch b/pkgs/tools/security/passage/darwin-getopt-path.patch
index 1fe1efde1ac1..0225f05c19d0 100644
--- a/pkgs/tools/security/passage/darwin-getopt-path.patch
+++ b/pkgs/tools/security/passage/darwin-getopt-path.patch
@@ -7,6 +7,6 @@ index 9a1fda8..4f7ce3d 100644
  }
  
 -GETOPT="$({ test -x /usr/local/opt/gnu-getopt/bin/getopt && echo /usr/local/opt/gnu-getopt; } || brew --prefix gnu-getopt 2>/dev/null || { command -v port &>/dev/null && echo /opt/local; } || echo /usr/local)/bin/getopt"
-+GETOPT="@GETOPT@"
++GETOPT="@getopt@/bin/getopt"
  SHRED="srm -f -z"
  BASE64="openssl base64"
diff --git a/pkgs/tools/security/passage/default.nix b/pkgs/tools/security/passage/default.nix
index 57e01fe39c54..df3bd95d966b 100644
--- a/pkgs/tools/security/passage/default.nix
+++ b/pkgs/tools/security/passage/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   patches = [
     (substituteAll {
       src = ./darwin-getopt-path.patch;
-      GETOPT = "${getopt}/bin/getopt";
+      inherit getopt;
     })
   ];
 
