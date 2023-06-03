From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lammps: Add backwards compatible link to lmp_serial
Date: Sat, 03 Jun 2023 22:40:24 +0000
Message-ID: <235853.patch.9c992236665b@nixpkgs.nixlore.dev>
In-Reply-To: <235853@nixpkgs.nixlore.dev>
References: <235853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235853/commits/9c992236665be78f24d8e472dde9fbef4d0c06fb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/lammps/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
index 8f2b0e5c046e..e8ad77f7d4dc 100644
--- a/pkgs/applications/science/molecular-dynamics/lammps/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
@@ -72,6 +72,11 @@ stdenv.mkDerivation rec {
     mpi
   ];
 
+  # For backwards compatibility
+  postInstall = ''
+    ln -s $out/bin/lmp $out/bin/lmp_serial
+  '';
+
   meta = with lib; {
     description = "Classical Molecular Dynamics simulation code";
     longDescription = ''
