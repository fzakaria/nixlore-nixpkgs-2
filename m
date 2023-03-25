From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luametatex: init at 2.10.07
Date: Sat, 25 Mar 2023 19:43:59 +0000
Message-ID: <223122.patch.7f158bcc590b@nixpkgs.nixlore.dev>
In-Reply-To: <223122@nixpkgs.nixlore.dev>
References: <223122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223122/commits/7f158bcc590b8c5e4d51469ccc284ecf9fe8f7c2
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
index 000000000000..45b473c131d6
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/luametatex/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, fetchFromGitHub, cmake, ... }:
+stdenv.mkDerivation rec {
+  pname = "luametatex";
+  version = "2.10.07";
+
+  src = fetchFromGitHub {
+    owner = "contextgarden";
+    repo = "luametatex";
+    rev = "v${version}";
+    hash = "sha256-Ysq/6ms42rczyHAlSO8qwfMxCNT1fvO+x8nmkmSZR54=";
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
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 261872100c73..125f2671c132 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4803,6 +4803,8 @@ with pkgs;
 
   lkproof = callPackage ../tools/typesetting/tex/lkproof { };
 
+  luametatex = callPackage ../tools/typesetting/tex/luametatex { };
+
   mftrace = callPackage ../tools/typesetting/tex/mftrace { };
 
   # Keep the old PGF since some documents don't render properly with
