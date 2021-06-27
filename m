From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastd: 21 -> 22
Date: Sun, 27 Jun 2021 11:33:29 +0000
Message-ID: <128301.patch.1aa91b6b840f@nixpkgs.nixlore.dev>
In-Reply-To: <128301@nixpkgs.nixlore.dev>
References: <128301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128301/commits/1aa91b6b840f0d3abb5be900d24a2984905db427
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fastd.readthedocs.io/en/latest/releases/v22.html
---
 pkgs/tools/networking/fastd/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/fastd/default.nix b/pkgs/tools/networking/fastd/default.nix
index 493112b93ac0..8d1594b8187d 100644
--- a/pkgs/tools/networking/fastd/default.nix
+++ b/pkgs/tools/networking/fastd/default.nix
@@ -5,6 +5,7 @@
 , meson
 , ninja
 , pkg-config
+, libmnl
 , libuecc
 , libsodium
 , libcap
@@ -14,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fastd";
-  version = "21";
+  version = "22";
 
   src = fetchFromGitHub {
     owner  = "Neoraider";
     repo = "fastd";
     rev = "v${version}";
-    sha256 = "1p4k50dk8byrghbr0fwmgwps8df6rlkgcd603r14i71m5g27z5gw";
+    sha256 = "0qni32j7d3za9f87m68wq8zgalvfxdrx1zxi6l4x7vvmpcw5nhpq";
   };
 
   nativeBuildInputs = [
@@ -36,6 +37,8 @@ stdenv.mkDerivation rec {
     libsodium
     libuecc
     openssl
+  ] ++ lib.optionals (stdenv.isLinux) [
+    libmnl
   ];
 
   # some options are only available on x86
