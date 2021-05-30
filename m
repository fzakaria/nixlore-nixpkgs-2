From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpg-cli: unstable-2021-05-27 -> 0.3.0
Date: Sun, 30 May 2021 17:00:03 +0000
Message-ID: <124981.patch.e546f9766460@nixpkgs.nixlore.dev>
In-Reply-To: <124981@nixpkgs.nixlore.dev>
References: <124981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124981/commits/e546f97664601f3828a92f76fa2b2a12d05fb1d5
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rpg-cli/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/rpg-cli/default.nix b/pkgs/games/rpg-cli/default.nix
index 1e07c3418fcc..0c3a58c98a96 100644
--- a/pkgs/games/rpg-cli/default.nix
+++ b/pkgs/games/rpg-cli/default.nix
@@ -2,17 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rpg-cli";
-  version = "unstable-2021-05-27";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "facundoolano";
     repo = pname;
-    # certain revision because the Cargo.lock was checked-in in that commit
-    rev = "4d8a1dac79a1d29d79c0c874475037769dcef5a1";
-    sha256 = "sha256-qfj1uij9lYyfyHFUnVi9I0ELOoObjFG2NS9UreC/xio=";
+    rev = version;
+    sha256 = "sha256-pcVxUX6CPIE5GJniXbAiwZQjwv2eer8LevFl6gASKmM=";
   };
 
-  cargoSha256 = "sha256-I+rSfuiGFdzA5zqPfvMPcERaQfiX92LW2NKjazWh9c4=";
+  cargoSha256 = "sha256-4DB3Zj9awmKX5t1zCgWxetz/+tl6ojpCEKxWpZFlMcw=";
 
   # tests assume the authors macbook, and thus fail
   doCheck = false;
@@ -22,6 +21,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/facundoolano/rpg-cli";
     license = licenses.mit;
     maintainers = with maintainers; [ legendofmiracles ];
-    mainProgram = "rpg-cli";
   };
 }
