From: "Guilhem Vallat" <guilhem.vallat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-nextest: add clarification on tests status
Date: Fri, 29 Apr 2022 08:57:26 +0000
Message-ID: <170877.patch.fe5a48156b65@nixpkgs.nixlore.dev>
In-Reply-To: <170877@nixpkgs.nixlore.dev>
References: <170877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170877/commits/fe5a48156b6561c21dd883df83268b4ce7102494
X-GitHub-Login: Guiguiprim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-nextest/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-nextest/default.nix b/pkgs/development/tools/rust/cargo-nextest/default.nix
index 2c00f12f1112..c9bcb9314ab6 100644
--- a/pkgs/development/tools/rust/cargo-nextest/default.nix
+++ b/pkgs/development/tools/rust/cargo-nextest/default.nix
@@ -13,7 +13,9 @@ rustPlatform.buildRustPackage rec {
 
   cargoSha256 = "sha256-1TJ96ilHX+LGkrMLXIK4rAebVxNQpRTYo9RnPE6BmmU=";
 
-  cargoTestFlags = [ # TODO: investigate some more why these tests fail in nix
+  cargoTestFlags = [
+    # TODO: investigate some more why these tests fail in nix
+    # => Tests are known not to run correctly with the default test-runner: see CONTRIBUTING.md in the project repo
     "--"
     "--skip=tests_integration::test_relocated_run"
     "--skip=tests_integration::test_run"
