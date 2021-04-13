From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] gxlimg: Init at 2020-10-30
Date: Tue, 13 Apr 2021 21:47:00 +0000
Message-ID: <119371.patch.bec6d2df28b3@nixpkgs.nixlore.dev>
In-Reply-To: <119371@nixpkgs.nixlore.dev>
References: <119371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119371/commits/bec6d2df28b3750ca00e85eccbb24c5ce3088779
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/gxlimg/default.nix    | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/misc/gxlimg/default.nix

diff --git a/pkgs/misc/gxlimg/default.nix b/pkgs/misc/gxlimg/default.nix
new file mode 100644
index 000000000000..004b915d26dc
--- /dev/null
+++ b/pkgs/misc/gxlimg/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, openssl }:
+
+stdenv.mkDerivation rec {
+  pname = "gxlimg";
+  version = "unstable-2020-10-30";
+
+  src = fetchFromGitHub {
+    owner = "repk";
+    repo = pname;
+    rev = "c545568fdd6a0470da4265a3532f5e652646707f";
+    sha256 = "05799f3gdxjqcv0s7bba724n8pxr0hldcj0p5n9ab92vgasgnpcq";
+  };
+
+  buildInputs = [
+    openssl
+  ];
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mv gxlimg "$out/bin"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/repk/gxlimg";
+    description = "Boot Image creation tool for amlogic s905x (GXL)";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ samueldr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 177632e66738..62466fd33205 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2597,6 +2597,8 @@ in
 
   gti = callPackage ../tools/misc/gti { };
 
+  gxlimg = callPackage ../misc/gxlimg { };
+
   hdate = callPackage ../applications/misc/hdate { };
 
   heatseeker = callPackage ../tools/misc/heatseeker { };
