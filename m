From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] humility: fix eval with aliases disabled
Date: Sun, 30 Oct 2022 16:48:38 +0000
Message-ID: <198673.patch.68dddfca5e4c@nixpkgs.nixlore.dev>
In-Reply-To: <198673@nixpkgs.nixlore.dev>
References: <198673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198673/commits/68dddfca5e4c62bdbb4cdca5aca5df2f81d5e6ef
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 63d54a85c19 ("humility: init at unstable-2022-09-15")
---
 pkgs/development/tools/rust/humility/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/humility/default.nix b/pkgs/development/tools/rust/humility/default.nix
index 92e3e78077c1..8b1cd5e6420f 100644
--- a/pkgs/development/tools/rust/humility/default.nix
+++ b/pkgs/development/tools/rust/humility/default.nix
@@ -1,7 +1,7 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
-, libusb
+, libusb1
 , libftdi
 , cargo-readme
 , pkg-config
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
   version = "unstable-2022-09-15";
 
   nativeBuildInputs = [ pkg-config cargo-readme ];
-  buildInputs = [ libusb libftdi ];
+  buildInputs = [ libusb1 libftdi ];
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
