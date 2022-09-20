From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wasilibc: Disable bulk memory operations
Date: Tue, 20 Sep 2022 19:34:08 +0000
Message-ID: <192116.patch.2f91ac81a856@nixpkgs.nixlore.dev>
In-Reply-To: <192116@nixpkgs.nixlore.dev>
References: <192116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192116/commits/2f91ac81a856d9cc10b22899d58707a98dae0d92
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox's vendored wasm2c version does not supported those yet.

via https://bugzilla.mozilla.org/show_bug.cgi?id=1773200#c4
and https://hg.mozilla.org/mozilla-central/rev/d190451aa436
---
 pkgs/development/libraries/wasilibc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index 9308e0a0106c..09c3d0d95f7b 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -38,7 +38,10 @@ stdenv.mkDerivation {
       "SYSROOT_LIB:=$SYSROOT_LIB"
       "SYSROOT_INC:=$SYSROOT_INC"
       "SYSROOT_SHARE:=$SYSROOT_SHARE"
+      # https://bugzilla.mozilla.org/show_bug.cgi?id=1773200
+      "BULK_MEMORY_SOURCES:="
     )
+
   '';
 
   enableParallelBuilding = true;
