From: "Ethin Probst" <harlydavidsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/tools/alire/default.nix: add runhook for install phase
Date: Fri, 22 Jul 2022 03:28:36 +0000
Message-ID: <182418.patch.fa8eea32b519@nixpkgs.nixlore.dev>
In-Reply-To: <182418@nixpkgs.nixlore.dev>
References: <182418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182418/commits/fa8eea32b51913811f03f0f10ae3a39704ac5e05
X-GitHub-Login: ethindp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/tools/alire/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/alire/default.nix b/pkgs/development/tools/alire/default.nix
index 22b7130bd66a..e646ec23444b 100644
--- a/pkgs/development/tools/alire/default.nix
+++ b/pkgs/development/tools/alire/default.nix
@@ -24,7 +24,11 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+    
     gprinstall --mode=usage -P alr_env -p -r --prefix=$out
+    
+    runHook postInstall
   '';
 
   meta = with lib; {
