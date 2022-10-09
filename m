From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libxcrypt: divert manpages into man output
Date: Sun, 09 Oct 2022 19:31:32 +0000
Message-ID: <195271.patch.8918d77d2495@nixpkgs.nixlore.dev>
In-Reply-To: <195271@nixpkgs.nixlore.dev>
References: <195271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195271/commits/8918d77d2495baaa6b4d4d2f8dad3de3043d9946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxcrypt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index dc2c5d3fb6cc..44b906f0d2f6 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-npNoEfn60R28ozyhm9l8VcUus8oVkB8nreBGzHnmnoc=";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   configureFlags = [
     "--enable-hashes=all"
     "--enable-obsolete-api=glibc"
