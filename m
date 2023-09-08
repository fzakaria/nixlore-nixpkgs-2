From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitoxide: fix build issues with cargo-auditable #253911
Date: Fri, 08 Sep 2023 20:04:10 +0000
Message-ID: <254087.patch.63c21b356452@nixpkgs.nixlore.dev>
In-Reply-To: <254087@nixpkgs.nixlore.dev>
References: <254087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254087/commits/63c21b35645233f73c5ddf55b6bd29b82a7810da
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-auditable` requires some metadata which is private in `gitoxide`,
for further details look at the linked issues in #253911.

This uses a patch to the `Cargo.toml` to fix the build errors. It is a
simple rename and doesn't affect any kind of functionality AFAIK.
---
 pkgs/applications/version-management/gitoxide/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/version-management/gitoxide/default.nix b/pkgs/applications/version-management/gitoxide/default.nix
index 21f4d870894e..082fba3cb0eb 100644
--- a/pkgs/applications/version-management/gitoxide/default.nix
+++ b/pkgs/applications/version-management/gitoxide/default.nix
@@ -1,6 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 , stdenv
@@ -24,6 +25,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-WZctsAxGojrGufF8CwUiw1xWzn9qVZUphDE3KmGTGy4=";
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Byron/gitoxide/pull/1024.patch";
+      hash = "sha256-rzZxo9szOHCMloyn+2+UKj1Brw7KZqe3YoeAKfZSMgk=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [ curl ] ++ (if stdenv.isDarwin
