From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils: 2019-05-03 -> 0.0.2
Date: Mon, 11 Jan 2021 15:11:54 +0000
Message-ID: <109025.patch.5d1545843970@nixpkgs.nixlore.dev>
In-Reply-To: <109025@nixpkgs.nixlore.dev>
References: <109025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109025/commits/5d1545843970093f7e0b5001525d69bcb2d2e642
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/uutils-coreutils/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
index f18deb0c83de..f0adb616808b 100644
--- a/pkgs/tools/misc/uutils-coreutils/default.nix
+++ b/pkgs/tools/misc/uutils-coreutils/default.nix
@@ -2,19 +2,24 @@
 , Security
 }:
 
-rustPlatform.buildRustPackage {
-  name = "uutils-coreutils-2019-05-03";
+let
+  pname = "uutils-coreutils";
+  version = "0.0.2";
+
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "coreutils";
-    rev = "036dd812958ace22d973acf7b370f58072049dac";
-    sha256 = "0d9w3iiphhsk7l5l34682wayp90rgq5a3d94l3qdvhcqkfmpg727";
+    rev = version;
+    sha256 = "0rlvwmyk8c597x1krvlyyqhk1m7g2pz2rkwsam8yj3ksb670g53j";
   };
+in
+rustPlatform.buildRustPackage {
+  inherit pname version src;
 
   # too many impure/platform-dependent tests
   doCheck = false;
 
-  cargoSha256 = "186hwzdpy7j0gw7491qx02vy4di5md47hipf1xxi1qccvmcfghwh";
+  cargoSha256 = "102gx1fm37zrvi1jmbv2fj9ds7j7s00aqa9880pja3sh6ykqk0rb";
 
   makeFlags =
     [ "CARGO=${cargo}/bin/cargo" "PREFIX=$(out)" "PROFILE=release" "INSTALLDIR_MAN=$(out)/share/man/man1" ]
