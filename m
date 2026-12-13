From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rvtk: Point configure to vtk dir
Date: Sun, 13 Dec 2026 21:00:57 +0000
Message-ID: <602035.patch.cbb487cb829b@nixpkgs.nixlore.dev>
In-Reply-To: <602035@nixpkgs.nixlore.dev>
References: <602035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602035/commits/cbb487cb829ba7fe93607a4c525e734b6d4e6417
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a883678caaf2..f87393b27bd4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -3235,6 +3235,12 @@ let
       '';
     });
 
+    rvtk = old.rvtk.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        VTK_DIR = "${lib.getDev pkgs.vtk}";
+      };
+    });
+
     s2 = old.s2.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         S2_FORCE_BUNDLED_ABSEIL = "false";
