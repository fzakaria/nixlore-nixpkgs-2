From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] luametatex: init at 2.10.08
Date: Wed, 07 Jun 2023 01:36:55 +0000
Message-ID: <236382.patch.11f4310dbf23@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382/commits/11f4310dbf23af7b36cbb1b89feef2e159379f2e
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/luametatex/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/luametatex/default.nix

diff --git a/pkgs/tools/typesetting/tex/luametatex/default.nix b/pkgs/tools/typesetting/tex/luametatex/default.nix
new file mode 100644
index 000000000000..4ed647d7234c
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/luametatex/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchFromGitHub, cmake, ... }:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "luametatex";
+  version = "2.10.08";
+
+  src = fetchFromGitHub {
+    owner = "contextgarden";
+    repo = "luametatex";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KLRsJVzGyfbOfFSxUyT8mdxZ1Ud4EZrSxVB72i5jREU=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with lib; {
+    description = "minimal tex engine based on luatex";
+    homepage = "https://www.pragma-ade.nl/luametatex-1.htm";
+    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ apfelkuchen6 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27638f308334..13191daee77c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5318,6 +5318,8 @@ with pkgs;
 
   lkproof = callPackage ../tools/typesetting/tex/lkproof { };
 
+  luametatex = callPackage ../tools/typesetting/tex/luametatex { };
+
   mftrace = callPackage ../tools/typesetting/tex/mftrace { };
 
   # Keep the old PGF since some documents don't render properly with
