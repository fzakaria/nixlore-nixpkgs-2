From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] github-runner: formatting nits
Date: Thu, 18 Mar 2021 20:01:23 +0000
Message-ID: <116775.patch.fd1f0d275444@nixpkgs.nixlore.dev>
In-Reply-To: <116775@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775/commits/fd1f0d275444156741ebd7c295735caf0e3c2486
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/github-runner/default.nix  | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
index 92e1e67ec41c..cd82a8f4f1c1 100644
--- a/pkgs/development/tools/continuous-integration/github-runner/default.nix
+++ b/pkgs/development/tools/continuous-integration/github-runner/default.nix
@@ -111,8 +111,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # Relax the version requirement
     substituteInPlace src/global.json \
-      --replace '3.1.302' \
-                '${dotnetSdk.version}'
+      --replace '3.1.302' '${dotnetSdk.version}'
 
     # Disable specific tests
     substituteInPlace src/dir.proj \
@@ -121,8 +120,7 @@ stdenv.mkDerivation rec {
 
     # Fix FHS path
     substituteInPlace src/Test/L0/Util/IOUtilL0.cs \
-      --replace '/bin/ln' \
-                '${coreutils}/bin/ln'
+      --replace '/bin/ln' '${coreutils}/bin/ln'
   '';
 
   configurePhase = ''
