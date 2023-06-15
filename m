From: "Peter Hebden" <peterhebden6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add git nativeBuildDependency
Date: Thu, 15 Jun 2023 04:20:00 +0000
Message-ID: <237862.patch.101f5e503277@nixpkgs.nixlore.dev>
In-Reply-To: <237862@nixpkgs.nixlore.dev>
References: <237862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237862/commits/101f5e5032772f958858a5da43f07958c81e49d7
X-GitHub-Login: Piturnah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gex/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gex/default.nix b/pkgs/applications/version-management/gex/default.nix
index 9c56dfb3e441..7f29fd7f9418 100644
--- a/pkgs/applications/version-management/gex/default.nix
+++ b/pkgs/applications/version-management/gex/default.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, git
 , openssl
 , pkg-config
 , rustPlatform
@@ -19,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-+FwXm3QN9bt//dWqzkBzsGigyl1SSY4/P29QtV75V6M=";
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config git ];
   buildInputs = [ openssl ];
 
   meta = with lib; {
