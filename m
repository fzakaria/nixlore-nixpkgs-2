From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molbar: migrate wrapper to by-name
Date: Sun, 13 Dec 2026 20:49:38 +0000
Message-ID: <602021.patch.99a770edf8d3@nixpkgs.nixlore.dev>
In-Reply-To: <602021@nixpkgs.nixlore.dev>
References: <602021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602021/commits/99a770edf8d3081c0debfd4805da04e01686c901
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molbar/package.nix | 5 +++++
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 5 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mo/molbar/package.nix

diff --git a/pkgs/by-name/mo/molbar/package.nix b/pkgs/by-name/mo/molbar/package.nix
new file mode 100644
index 000000000000..453aad267fc1
--- /dev/null
+++ b/pkgs/by-name/mo/molbar/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.molbar
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 454825fca2da..35f7025ccd1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9060,8 +9060,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  molbar = with python3Packages; toPythonApplication molbar;
-
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
 
   siesta-mpi = callPackage ../by-name/si/siesta/package.nix { useMpi = true; };
