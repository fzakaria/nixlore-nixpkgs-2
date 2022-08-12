From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 12 Aug 2022 10:04:20 +0000
Message-ID: <186252.patch.25cbeb410b62@nixpkgs.nixlore.dev>
In-Reply-To: <186252@nixpkgs.nixlore.dev>
References: <186252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186252/commits/25cbeb410b6202b636b07b36a86a268f74955e83
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-tauri/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/cargo-tauri/default.nix b/pkgs/development/tools/rust/cargo-tauri/default.nix
index 50c65bd0a2dd..1112ae8cb036 100644
--- a/pkgs/development/tools/rust/cargo-tauri/default.nix
+++ b/pkgs/development/tools/rust/cargo-tauri/default.nix
@@ -8,9 +8,11 @@
 , gtk3
 , webkitgtk
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "tauri";
   version = "1.0.5";
+
   src = fetchFromGitHub {
     owner = "tauri-apps";
     repo = pname;
@@ -28,7 +30,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   meta = with lib; {
-    description = "Build smaller, faster, and more secure desktop applications with a web frontend.";
+    description = "Build smaller, faster, and more secure desktop applications with a web frontend";
     homepage = "https://tauri.app/";
     license = with licenses; [ asl20 /* or */ mit ];
     maintainers = with maintainers; [ dit7ya ];
