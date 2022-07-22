From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/development/tools/alire/default.nix: add runhook
Date: Fri, 22 Jul 2022 03:28:35 +0000
Message-ID: <182418.patch.42138f171348@nixpkgs.nixlore.dev>
In-Reply-To: <182418@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418/commits/42138f171348851602b3f7418f2d90fa0194a54e
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/tools/alire/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
index 404eb6f8aacc..22b7130bd66a 100644
--- a/pkgs/development/tools/alire/default.nix
+++ b/pkgs/development/tools/alire/default.nix
@@ -16,7 +16,11 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ gnat gprbuild ];
 
   buildPhase = ''
+    runHook preBuild
+    
     gprbuild -j0 -P alr_env
+    
+    runHook postBuild
   '';
 
   installPhase = ''
