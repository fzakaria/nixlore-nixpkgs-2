From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: fix tests
Date: Sun, 21 Feb 2021 00:24:11 +0000
Message-ID: <113849.patch.93ad10e16bf6@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849/commits/93ad10e16bf6fa416b222ecbc21b74b01f187882
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index f207eda0de89..32e822437e29 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -1,7 +1,7 @@
 { stdenv, lib, fetchFromGitHub, rustPlatform
 , openssl, pkg-config, protobuf
 , Security, libiconv, rdkafka
-, tzdata
+, tzdata, fetchpatch
 
 , features ?
     ((if stdenv.isAarch64
@@ -26,6 +26,15 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0q6x3fvwwh18iyznqlr09n3zppzgw9jaz973s8haz54hnxj16wx0";
   };
 
+  patches = [
+    # Changes tests not to assume the current year is 2020. Should be included
+    # In the next release after v0.11.1
+    (fetchpatch {
+      url = "https://github.com/timberio/vector/commit/1ff96dc57ea8bff0aad29c107335947f612c21b2.patch";
+      sha256 = "0kx01wk8jl3xjrk4s0syn2pjm4sfykqyz35l28lqx2v1q8mac3qd";
+    })
+  ];
+
   cargoSha256 = "Y/vDYXWQ65zZ86vTwP4aCZYCMZuqbz6tpfv4uRkFAzc=";
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ openssl protobuf rdkafka ]
