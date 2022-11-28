From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vortex: init at 1.6.14
Date: Mon, 28 Nov 2022 05:18:48 +0000
Message-ID: <203404.patch.90c446303e35@nixpkgs.nixlore.dev>
In-Reply-To: <203404@nixpkgs.nixlore.dev>
References: <203404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203404/commits/90c446303e351c223b83c11eef42d98c5b411532
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #147228. Depends on [upstream
issue](https://github.com/Nexus-Mods/Vortex/issues/2862).
---
 pkgs/games/vortex/default.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/games/vortex/default.nix

diff --git a/pkgs/games/vortex/default.nix b/pkgs/games/vortex/default.nix
new file mode 100644
index 000000000000..c5f117f757a5
--- /dev/null
+++ b/pkgs/games/vortex/default.nix
@@ -0,0 +1,33 @@
+{pkgs}:
+let
+  version = "1.6.14";
+in
+pkgs.mkYarnPackage {
+  name = "vortex";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "Nexus-Mods";
+    repo = "Vortex";
+    rev = "v${version}";
+    sha256 = "sha256-X18lyVUMPlP+dkBXcqDimQlwUWVBg6PmoDbBPoO5LUs=";
+    fetchSubmodules = true;
+  };
+
+  yarnPreBuild = ''
+    yarn config set msvs_version 2022
+  '';
+
+  extraBuildInputs = [
+    pkgs.python3
+  ];
+
+  meta = {
+    description = "Mod manager";
+    homepage = "https://www.nexusmods.com/site/mods/1";
+    changelog = "https://github.com/Nexus-Mods/Vortex/releases/tag/v${version}";
+    license = pkgs.lib.licenses.gpl3Only;
+    maintainers = [
+      pkgs.lib.maintainers.l0b0
+    ];
+  };
+}
