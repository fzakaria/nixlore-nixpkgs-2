From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zps: init at 1.2.8
Date: Thu, 09 Feb 2023 23:39:58 +0000
Message-ID: <215595.patch.469a7b73899f@nixpkgs.nixlore.dev>
In-Reply-To: <215595@nixpkgs.nixlore.dev>
References: <215595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215595/commits/469a7b73899f89e5d3e890555b158a58e0ab7be1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/zps/default.nix | 36 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/system/zps/default.nix

diff --git a/pkgs/tools/system/zps/default.nix b/pkgs/tools/system/zps/default.nix
new file mode 100644
index 000000000000..f4003ed934d6
--- /dev/null
+++ b/pkgs/tools/system/zps/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zps";
+  version = "1.2.8";
+
+  src = fetchFromGitHub {
+    owner = "orhun";
+    repo = "zps";
+    rev = version;
+    hash = "sha256-t0kVMrJn+eqUUD98pp3iIK28MoLwOplLk0sYgRJkO4c=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/applications
+    substitute ../.application/zps.desktop $out/share/applications/zps.desktop \
+      --replace Exec=zps Exec=$out/zps \
+  '';
+
+  meta = with lib; {
+    description = "A small utility for listing and reaping zombie processes on GNU/Linux";
+    homepage = "https://github.com/orhun/zps";
+    changelog = "https://github.com/orhun/zps/releases/tag/${version}";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ figsoda ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 345252b22a5a..8c0961167b63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13737,6 +13737,8 @@ with pkgs;
 
   zplug = callPackage ../shells/zsh/zplug { };
 
+  zps = callPackage ../tools/system/zps { };
+
   zi = callPackage ../shells/zsh/zi {};
 
   zinit = callPackage ../shells/zsh/zinit {} ;
