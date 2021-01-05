From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: 1.0.0-alpha.24 -> 1.0.0-alpha.31
Date: Tue, 05 Jan 2021 19:34:46 +0000
Message-ID: <108506.patch.e5b7330471da@nixpkgs.nixlore.dev>
In-Reply-To: <108506@nixpkgs.nixlore.dev>
References: <108506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108506/commits/e5b7330471da65378c575dec6b931c1257bb5888
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/pijul/default.nix      | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 1439f7922489..fd8a0ac1d302 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -1,26 +1,28 @@
 { stdenv
+, darwin
 , fetchCrate
-, rustPlatform
-, pkg-config
 , libsodium
 , openssl
+, pkg-config
+, rustPlatform
 , xxHash
 , zstd
-, darwin
-, gitImportSupport ? true
-, libgit2 ? null
+# Optionals
+, gitImportSupport ? true, libgit2 ? null
 }:
 
+assert gitImportSupport -> libgit2 != null;
+
 rustPlatform.buildRustPackage rec {
   pname = "pijul";
-  version = "1.0.0-alpha.24";
+  version = "1.0.0-alpha.31";
 
   src = fetchCrate {
     inherit version pname;
-    sha256 = "1h1vgx0zlymnhalqsgmp9gv6sxbizmyryldx5vzl6djl23dvzd6s";
+    sha256 = "1zj55qpc4fwjx97yq2lilhvxkx0lip5nmb6flcxlzl6d0aa10b3m";
   };
 
-  cargoSha256 = "1yx7qqfyabhrf6mcca4frdcp9a426khp90nznhshhm71liqr9y44";
+  cargoSha256 = "040m7fid4wq50dmfymvk9250fr3h5j83m90rshzm7qv8gxnkj2az";
 
   cargoBuildFlags = stdenv.lib.optional gitImportSupport "--features=git";
 
@@ -36,6 +38,6 @@ rustPlatform.buildRustPackage rec {
     description = "A distributed version control system";
     homepage = "https://pijul.org";
     license = with licenses; [ gpl2Plus ];
-    maintainers = with maintainers; [ gal_bolle dywedir ];
+    maintainers = with maintainers; [ dywedir fabianhjr gal_bolle ];
   };
 }
