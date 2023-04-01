From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pymol: remove broken mark for darwin
Date: Sat, 01 Apr 2023 12:04:12 +0000
Message-ID: <224200.patch.5ac95120d548@nixpkgs.nixlore.dev>
In-Reply-To: <224200@nixpkgs.nixlore.dev>
References: <224200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224200/commits/5ac95120d54849d372d51e9171d53ca87148c766
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug has been resolved by changing the backend to Qt
in this commit, ab3f0771a42aef7e691815209119bb49d1c63f93.
---
 pkgs/applications/science/chemistry/pymol/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
index 15a1e3158233..155d521549e3 100644
--- a/pkgs/applications/science/chemistry/pymol/default.nix
+++ b/pkgs/applications/science/chemistry/pymol/default.nix
@@ -70,7 +70,6 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     inherit description;
     homepage = "https://www.pymol.org/";
     license = licenses.mit;
