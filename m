From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bear: use ninja
Date: Mon, 19 Jun 2023 07:51:42 +0000
Message-ID: <238531.patch.c26b580c8cb6@nixpkgs.nixlore.dev>
In-Reply-To: <238531@nixpkgs.nixlore.dev>
References: <238531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238531/commits/c26b580c8cb6b1b9deeb26817d0bc12392f80391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bear/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bear/default.nix b/pkgs/development/tools/build-managers/bear/default.nix
index 2e278f0748d8..b05eb88cf8f0 100644
--- a/pkgs/development/tools/build-managers/bear/default.nix
+++ b/pkgs/development/tools/build-managers/bear/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv
 , fetchFromGitHub
 , cmake
+, ninja
 , pkg-config
 , grpc
 , protobuf
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    ninja
     pkg-config
 
     # Used for functional tests, which run during buildPhase.
