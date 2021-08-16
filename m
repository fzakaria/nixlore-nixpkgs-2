From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soupault: init at 3.1.0
Date: Mon, 16 Aug 2021 10:16:36 +0000
Message-ID: <134306.patch.0c6dd2ceb466@nixpkgs.nixlore.dev>
In-Reply-To: <134306@nixpkgs.nixlore.dev>
References: <134306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134306/commits/0c6dd2ceb4669179ae8e9c39bb223da4a3d347bb
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/soupault/default.nix | 41 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/typesetting/soupault/default.nix

diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
new file mode 100644
index 000000000000..5b0619468efb
--- /dev/null
+++ b/pkgs/tools/typesetting/soupault/default.nix
@@ -0,0 +1,41 @@
+{ fetchFromGitHub, ocamlPackages, lib }:
+
+ocamlPackages.buildDunePackage rec {
+  pname = "soupault";
+  version = "3.1.0";
+
+  useDune2 = true;
+
+  src = fetchFromGitHub {
+    owner = "dmbaturin";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-SVNC2DbdciunSKTCmmX0SqaEXMe1DkVX4VJTqriI8Y4=";
+  };
+
+  buildInputs = with ocamlPackages; [
+    base64
+    containers
+    ezjsonm
+    fileutils
+    fmt
+    jingoo
+    lambdasoup
+    lua-ml
+    logs
+    odate
+    otoml
+    re
+    spelll
+    tsort
+    yaml
+  ];
+
+  meta = with lib; {
+    description = "A tool that helps you create and manage static websites";
+    homepage = "https://soupault.app/";
+    license = licenses.mit;
+    maintainers = [ maintainers.toastal ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20aecbc2994e..dc52c7c1fc6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4495,6 +4495,8 @@ with pkgs;
 
   sonobuoy = callPackage ../applications/networking/cluster/sonobuoy { };
 
+  soupault = callPackage ../tools/typesetting/soupault { };
+
   strawberry = libsForQt5.callPackage ../applications/audio/strawberry { };
 
   tealdeer = callPackage ../tools/misc/tealdeer {
