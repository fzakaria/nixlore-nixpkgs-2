From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed build and install phases and use subpackages
Date: Wed, 20 Apr 2022 19:04:56 +0000
Message-ID: <169470.patch.d4b26e90569d@nixpkgs.nixlore.dev>
In-Reply-To: <169470@nixpkgs.nixlore.dev>
References: <169470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169470/commits/d4b26e90569d36e0c328398144818e3445a4ed71
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/woodpecker-cli/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
index 24b2e8e376b8..54df4b179c20 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
@@ -7,8 +7,6 @@ buildGoModule rec {
 
   vendorSha256 = null;
 
-  doCheck = true;
-
   src = fetchFromGitHub {
     owner = "woodpecker-ci";
     repo = "woodpecker";
@@ -16,14 +14,7 @@ buildGoModule rec {
     sha256 = "sha256-ilywzKczcER7kO19X6vhn28HieeT7ZTSsoKyu802bS0=";
   };
 
-  buildPhase = ''
-    make build-cli
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv dist/woodpecker-cli $out/bin
-  '';
+  subPackages = [ "cmd/cli" ];
 
   meta = with lib; {
     mainProgram = "woodpecker";
