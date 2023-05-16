From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcpelauncher: add common info
Date: Tue, 16 May 2023 15:47:10 +0000
Message-ID: <232256.patch.688287468b60@nixpkgs.nixlore.dev>
In-Reply-To: <232256@nixpkgs.nixlore.dev>
References: <232256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232256/commits/688287468b60f63d3ff02b5a6acb0a7b7d6442ec
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mcpelauncher/common.nix            | 19 +++++++++++++
 .../mcpelauncher/nlohmann_json_373_dep.nix    | 27 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/games/mcpelauncher/common.nix
 create mode 100644 pkgs/games/mcpelauncher/nlohmann_json_373_dep.nix

diff --git a/pkgs/games/mcpelauncher/common.nix b/pkgs/games/mcpelauncher/common.nix
new file mode 100644
index 000000000000..b28bd63e8c9c
--- /dev/null
+++ b/pkgs/games/mcpelauncher/common.nix
@@ -0,0 +1,19 @@
+{ lib
+, callPackage
+}:
+
+{
+  owner = "minecraft-linux";
+
+  version = "0.9.0";
+
+  nlohmann_json_373 = callPackage ./nlohmann_json_373_dep.nix { };
+
+  description = "Unofficial launcher for the Android version of Minecraft: Bedrock Edition";
+
+  homepage = "https://mcpelauncher.readthedocs.io";
+
+  maintainers = with lib.maintainers; [ aleksana ];
+
+  platforms = lib.platforms.unix;
+}
diff --git a/pkgs/games/mcpelauncher/nlohmann_json_373_dep.nix b/pkgs/games/mcpelauncher/nlohmann_json_373_dep.nix
new file mode 100644
index 000000000000..72c334fce498
--- /dev/null
+++ b/pkgs/games/mcpelauncher/nlohmann_json_373_dep.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nlohmann_json";
+  version = "3.7.3";
+  src = fetchFromGitHub {
+    owner = "nlohmann";
+    repo = "json";
+    rev = "v${version}";
+    hash = "sha256-PNH+swMdjrh53Ioz2D8KuERKFpKM+iBf+eHo+HvwORM=";
+  };
+  nativeBuildInputs = [ cmake ];
+  cmakeFlags = [
+    "-DBuildTests=OFF"
+    "-DJSON_MultipleHeaders=ON"
+  ];
+  doCheck = false;
+  postInstall = "rm -rf $out/lib64";
+  meta = with lib; {
+    license = licenses.mit;
+    platforms = platforms.all;
+  };
+}
