From: "Valentin Brandl" <valentin.brandl@ebsnet.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add new input
Date: Mon, 07 Nov 2022 12:34:28 +0000
Message-ID: <200019.patch.cae11e8ebb8e@nixpkgs.nixlore.dev>
In-Reply-To: <200019@nixpkgs.nixlore.dev>
References: <200019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200019/commits/cae11e8ebb8e208aad05520ca4e787c7195892aa
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-deb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/cargo-deb/default.nix b/pkgs/development/tools/rust/cargo-deb/default.nix
index 9bf4e9e53d73..01d56dc64360 100644
--- a/pkgs/development/tools/rust/cargo-deb/default.nix
+++ b/pkgs/development/tools/rust/cargo-deb/default.nix
@@ -5,6 +5,7 @@
 , rust
 , libiconv
 , Security
+, dpkg
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +20,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
+  nativeBuildInputs = [ dpkg ];
 
   cargoSha256 = "sha256-PJLKEcbWlGqfi7RxWO4mwxByMD/qeK0MWy+r61WSKzo=";
 
