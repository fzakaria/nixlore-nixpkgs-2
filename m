From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] borgmatic: Add passthru.tests.version
Date: Sun, 11 Sep 2022 18:18:42 +0000
Message-ID: <190823.patch.31d2aff2430b@nixpkgs.nixlore.dev>
In-Reply-To: <190823@nixpkgs.nixlore.dev>
References: <190823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190823/commits/31d2aff2430b978a888c47ea2630e6914078963f
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/borgmatic/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index fbafa92c7196..bd41dd4854cb 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -1,4 +1,4 @@
-{ borgbackup, coreutils, lib, python3Packages, systemd, installShellFiles }:
+{ borgbackup, coreutils, lib, python3Packages, systemd, installShellFiles, borgmatic, testers }:
 
 python3Packages.buildPythonApplication rec {
   pname = "borgmatic";
@@ -41,6 +41,8 @@ python3Packages.buildPythonApplication rec {
                --replace sleep ${coreutils}/bin/sleep
   '';
 
+  passthru.tests.version = testers.testVersion { package = borgmatic; };
+
   meta = with lib; {
     description = "Simple, configuration-driven backup software for servers and workstations";
     homepage = "https://torsion.org/borgmatic/";
