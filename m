From: "jackkav" <jackkav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add offline flag
Date: Fri, 21 Jul 2023 00:02:34 +0000
Message-ID: <244595.patch.ab69eaeddb35@nixpkgs.nixlore.dev>
In-Reply-To: <244595@nixpkgs.nixlore.dev>
References: <244595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244595/commits/ab69eaeddb35b3bfaad39e7d9a1580db7a32d51d
X-GitHub-Login: jackkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/stremio-service/default.nix           | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/stremio-service/default.nix b/pkgs/applications/video/stremio-service/default.nix
index 1be6cdc70035..9fb0ffbfaa57 100644
--- a/pkgs/applications/video/stremio-service/default.nix
+++ b/pkgs/applications/video/stremio-service/default.nix
@@ -1,22 +1,23 @@
-{ lib, fetchFromGitHub, rustPlatform }:
+{ lib, fetchFromGitHub, rustPlatform, pkg-config, openssl, gtk3 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "stremio-service";
-  version = "0.1.6";
+  version = "6e987ff";
 
   src = fetchFromGitHub {
     owner = "Stremio";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "1hqps7l5qrjh9f914r5i6kmcz6f1yb951nv4lby0cjnp5l253kps";
+    rev = "6e987ff193696cca4b0ce78b93e3ca43477a7c37";
+    sha256 = "sha256-G3FQhsKmyyOLsNLfzwkFB/xJTwPQGnzVC6KbrXCDtjw=";
   };
-
-  cargoSha256 = "03wf9r2csi6jpa7v5sw5lpxkrk4wfzwmzx7k3991q3bdjzcwnnwp";
-
+  cargoBuildFlags = "--features=offline-build";
+  cargoSha256 = "sha256-NX43rF71wq/mFJJrxImUfpbnqRA9/kGb12yAjhHseYo=";
+  buildInputs = [ gtk3 openssl ];
+  nativeBuildInputs = [ pkg-config ];
   meta = with lib; {
     description = "A companion app for Stremio Web";
     homepage = "https://github.com/Stremio/stremio-service";
-    license = licenses.unlicense;
+    license = licenses.gpl2;
     maintainers = [ ];
   };
 }
