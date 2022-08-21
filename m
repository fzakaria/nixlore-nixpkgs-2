From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzip: build and install zless which went missing in gzip-1.12
Date: Sun, 21 Aug 2022 08:32:13 +0000
Message-ID: <187701.patch.23e5407bd45f@nixpkgs.nixlore.dev>
In-Reply-To: <187701@nixpkgs.nixlore.dev>
References: <187701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187701/commits/23e5407bd45f0364263d53b534bf2823abd9e24d
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/187697
---
 pkgs/tools/compression/gzip/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
index bd28ca63e80a..771188a98cd9 100644
--- a/pkgs/tools/compression/gzip/default.nix
+++ b/pkgs/tools/compression/gzip/default.nix
@@ -24,7 +24,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xz.bin ];
 
-  makeFlags = [ "SHELL=/bin/sh" "GREP=grep" ];
+  makeFlags = [
+    "SHELL=/bin/sh"
+    "GREP=grep"
+    # gzip 1.12 doesn't build `zless` unless it can find `less`, but we
+    # can avoid having `less` as a build input if we just override these.
+    "ZLESS_MAN=zless.1"
+    "ZLESS_PROG=zless"
+  ];
 
   # Many gzip executables are shell scripts that depend upon other gzip
   # executables being in $PATH.  Rather than try to re-write all the
