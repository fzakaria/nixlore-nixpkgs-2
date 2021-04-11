From: "Samir Talwar" <samir@noodlesandwich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] geckodriver: Inject `Security` directly.
Date: Sun, 11 Apr 2021 16:03:46 +0000
Message-ID: <119164.patch.b4a352b76ba8@nixpkgs.nixlore.dev>
In-Reply-To: <119164@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164/commits/b4a352b76ba836e6bb019067779c1c4a0ca18e60
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/geckodriver/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
index 48a55fb638bb..25c2dbf3a11c 100644
--- a/pkgs/development/tools/geckodriver/default.nix
+++ b/pkgs/development/tools/geckodriver/default.nix
@@ -2,7 +2,7 @@
 , fetchzip
 , rustPlatform
 , stdenv
-, darwin
+, Security
 , libiconv
 }:
 
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage {
   cargoPatches = [ ./cargo-lock.patch ];
   cargoSha256 = "1vajlcpyk77v6nvhs737yi8hs7ids9kz0sbwy29rm1vmmfjp2b27";
 
-  buildInputs = lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv Security ];
 
   meta = with lib; {
     description = "Proxy for using W3C WebDriver-compatible clients to interact with Gecko-based browsers";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b430c40cc8a..f4b59f2e95e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2510,7 +2510,9 @@ in
 
   go-neb = callPackage ../applications/networking/instant-messengers/go-neb { };
 
-  geckodriver = callPackage ../development/tools/geckodriver { };
+  geckodriver = callPackage ../development/tools/geckodriver {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
 
   geekbench = callPackage ../tools/misc/geekbench { };
 
