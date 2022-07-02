From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update pkgs/applications/virtualization/nixpacks/default.nix
Date: Sat, 02 Jul 2022 17:47:14 +0000
Message-ID: <179932.patch.0750ba892577@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932/commits/0750ba8925770360c8f59d40bf5f8ac382eadec7
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../virtualization/nixpacks/default.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/nixpacks/default.nix b/pkgs/applications/virtualization/nixpacks/default.nix
index 065c9324add5..8e78a1943b86 100644
--- a/pkgs/applications/virtualization/nixpacks/default.nix
+++ b/pkgs/applications/virtualization/nixpacks/default.nix
@@ -2,16 +2,20 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nixpacks";
-  version = "v0.1.7";
-  cargoSha256 = "iA8ODh1NmUBfyH6syvVD32jDeLYG2LeLTo2lQoO93lc=";
-  # skip test due FHS dependency
-  doCheck = false;
+  version = "0.1.7";
+
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = pname;
-    rev = version;
+    rev = "v${version}";
     sha256 = "UxdK2e5VYcOEYdZn0oGRFIVGiwnPixiZ3rOnqJDSQO8=";
   };
+
+  cargoSha256 = "iA8ODh1NmUBfyH6syvVD32jDeLYG2LeLTo2lQoO93lc=";
+
+  # skip test due FHS dependency
+  doCheck = false;
+
   meta = with lib; {
     description = "App source + Nix packages + Docker = Image Resources";
     homepage = "https://github.com/railwayapp/nixpacks";
