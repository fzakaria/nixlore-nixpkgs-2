From: "clr-cera" <93736542+clr-cera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] candy-icons: init at 2023-10-03
Date: Fri, 06 Oct 2023 00:48:55 +0000
Message-ID: <259287.patch.18324a8184f6@nixpkgs.nixlore.dev>
In-Reply-To: <259287@nixpkgs.nixlore.dev>
References: <259287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259287/commits/18324a8184f63ec1fb3fa219aef8a45bac32bb75
X-GitHub-Login: clr-cera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/candy-icons/default.nix | 31 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/data/icons/candy-icons/default.nix

diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
new file mode 100644
index 000000000000..e37d7326925e
--- /dev/null
+++ b/pkgs/data/icons/candy-icons/default.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "candy-icons";
+  version = "2023-10-03";
+
+  src = fetchFromGitHub {
+    owner = "EliverLara";
+    repo = "candy-icons";
+    rev = "bcf24f3308cc5e39f3e7d1bb43cb26f627f9ba8f";
+    sha256 = "sha256-NCXxH04GvrPE5mQO7JrU6SkjA+BaZokhyjKsm8m9p3g=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/icons
+    cp -r . $out/share/icons
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/EliverLara/candy-icons";
+    description = "Sweet gradient icons";
+    longDescription = "An icon theme colored with sweet gradients";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ clr-cera ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 44739bbaa121..8fc3265d4871 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29285,6 +29285,8 @@ with pkgs;
 
   caladea = callPackage ../data/fonts/caladea { };
 
+  candy-icons = callPackage ../data/icons/candy-icons { };
+
   canta-theme = callPackage ../data/themes/canta { };
 
   cantarell-fonts = callPackage ../data/fonts/cantarell-fonts { };
