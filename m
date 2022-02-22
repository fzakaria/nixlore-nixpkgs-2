From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jujutsu: 2022-02-21 -> 0.3.0
Date: Tue, 22 Feb 2022 20:23:34 +0000
Message-ID: <161421.patch.db020cccc2db@nixpkgs.nixlore.dev>
In-Reply-To: <161421@nixpkgs.nixlore.dev>
References: <161421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161421/commits/db020cccc2dbb5b72ffd89ab4fc02e8109c9099f
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/jujutsu/default.nix            | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/jujutsu/default.nix b/pkgs/applications/version-management/jujutsu/default.nix
index f0a17a29a494..1c50f3c6ed1f 100644
--- a/pkgs/applications/version-management/jujutsu/default.nix
+++ b/pkgs/applications/version-management/jujutsu/default.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "jujutsu";
-  version = "unstable-2022-02-21";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "martinvonz";
     repo = "jj";
-    rev = "f9298582a78a4d06e6b9c5b51c67e034e7406739";
-    sha256 = "sha256-BQldf1AQr91cvfvlajjfzXt8BVToKV7eq5k11MiX9QY=";
+    rev = "v${version}";
+    sha256 = "sha256-FG+Wibd45YOjQlHdQ4cQzPmOzLphpc6UaBoGYLE+OEM=";
   };
 
-  cargoSha256 = "sha256-VWI3GQImPMy5a/c3QkDNXONoXvuuI2ofAmdZaiWSFvc=";
+  cargoSha256 = "sha256-YfbHHEDrCmxo133+w38ykj5uphSDVa7cYw0gJ2u2c+c=";
 
   nativeBuildInputs = [
     pkg-config
@@ -44,14 +44,13 @@ rustPlatform.buildRustPackage rec {
     version = testVersion {
       package = jujutsu;
       command = "jj --version";
-      # Remove version on release builds
-      version = "0.2.0";
     };
   };
 
   meta = with lib; {
     description = "A Git-compatible DVCS that is both simple and powerful";
     homepage = "https://github.com/martinvonz/jj";
+    changelog = "https://github.com/martinvonz/jj/blob/v${version}/CHANGELOG.md";
     license = licenses.asl20;
     maintainers = with maintainers; [ _0x4A6F ];
   };
