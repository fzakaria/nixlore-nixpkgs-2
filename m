From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cargo-generate: 0.5.3 -> 0.6.1
Date: Mon, 05 Jul 2021 17:11:53 +0000
Message-ID: <129345.patch.1154586c2bbe@nixpkgs.nixlore.dev>
In-Reply-To: <129345@nixpkgs.nixlore.dev>
References: <129345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129345/commits/1154586c2bbe42ce2c8fc2a4afe2874069896b98
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../tools/rust/cargo-generate/default.nix            | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
index 040109da3adb..0b385269522f 100644
--- a/pkgs/development/tools/rust/cargo-generate/default.nix
+++ b/pkgs/development/tools/rust/cargo-generate/default.nix
@@ -2,27 +2,23 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-generate";
-  version = "0.5.3";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "ashleygwilliams";
     repo = "cargo-generate";
     rev = "v${version}";
-    sha256 = "sha256-RrDwq5VufMDsPlqRmBP3x2RUWU740L0L18noByO1IDY=";
+    sha256 = "0mclrkp3rbm9cs5g2x6k8dhbhdq53db16kfr3p07zb5iiyksvk5g";
   };
 
-  cargoSha256 = "sha256-/0pxEQFhovPRI4Knv5xq6+PHRuGN6+tF8CdK5X30LKI=";
+  cargoSha256 = "0pyfrd7cf6g71v660vk0q2wgwa4ga0ljwf5dzcszrgsjay3nnl7f";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl  ]
     ++ lib.optionals stdenv.isDarwin [ Security libiconv curl ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d) USER=nixbld
-    git config --global user.name Nixbld
-    git config --global user.email nixbld@localhost.localnet
-  '';
+  doCheck = false;
 
   meta = with lib; {
     description = "cargo, make me a project";
