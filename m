From: "Samir Talwar" <samir@noodlesandwich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] geckodriver: Only depend upon libiconv on Darwin.
Date: Sun, 11 Apr 2021 16:03:45 +0000
Message-ID: <119164.patch.583f83c73b88@nixpkgs.nixlore.dev>
In-Reply-To: <119164@nixpkgs.nixlore.dev>
References: <119164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119164/commits/583f83c73b88bf3954f086964fa9b6a5b74a81fc
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/geckodriver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
index 5d32375e56f1..48a55fb638bb 100644
--- a/pkgs/development/tools/geckodriver/default.nix
+++ b/pkgs/development/tools/geckodriver/default.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage {
   cargoPatches = [ ./cargo-lock.patch ];
   cargoSha256 = "1vajlcpyk77v6nvhs737yi8hs7ids9kz0sbwy29rm1vmmfjp2b27";
 
-  buildInputs = [ libiconv ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
 
   meta = with lib; {
     description = "Proxy for using W3C WebDriver-compatible clients to interact with Gecko-based browsers";
