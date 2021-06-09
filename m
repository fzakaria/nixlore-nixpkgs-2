From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/54] groonga: Fix LLVM 11 build by removing version file
Date: Wed, 09 Jun 2021 22:28:02 +0000
Message-ID: <126411.patch.48511c36e9db@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411/commits/48511c36e9db0083eb8288b76306f668c8a910c5
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/groonga/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index b405a4c2f09d..34c46f5b6494 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -2,6 +2,7 @@
 , suggestSupport ? false, zeromq, libevent, msgpack
 , lz4Support  ? false, lz4
 , zlibSupport ? false, zlib
+, autoconf, automake
 }:
 
 stdenv.mkDerivation rec {
@@ -14,12 +15,19 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-oBABhMKLezjPeHkWfqesy+ze+CPnWfmS17vCKC7fWEU=";
   };
 
+  preConfigure = ''
+    rm version
+    aclocal
+  '';
+
   buildInputs = with lib;
-     [ pkg-config mecab kytea libedit ]
+     [ mecab kytea libedit ]
     ++ optional lz4Support lz4
     ++ optional zlibSupport zlib
     ++ optionals suggestSupport [ zeromq libevent msgpack ];
 
+  nativeBuildInputs = [ autoconf automake pkg-config ];
+
   configureFlags = with lib;
        optional zlibSupport "--with-zlib"
     ++ optional lz4Support  "--with-lz4";
