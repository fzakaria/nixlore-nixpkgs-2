From: "lwb" <lwb-2021@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyline: init at 1.11.0
Date: Sun, 13 Dec 2026 18:20:12 +0000
Message-ID: <601959.patch.356b77395227@nixpkgs.nixlore.dev>
In-Reply-To: <601959@nixpkgs.nixlore.dev>
References: <601959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601959/commits/356b77395227dd5ee61104b3bb4733232918ebed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 34734785b751eebad3eff1838dd03f55e6d522eb)
---
 pkgs/by-name/fl/flyline/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fl/flyline/package.nix

diff --git a/pkgs/by-name/fl/flyline/package.nix b/pkgs/by-name/fl/flyline/package.nix
new file mode 100644
index 000000000000..7d4d69909634
--- /dev/null
+++ b/pkgs/by-name/fl/flyline/package.nix
@@ -0,0 +1,38 @@
+{
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "flyline";
+  version = "1.11.0";
+  src = fetchFromGitHub {
+    owner = "HalFrgrd";
+    repo = "flyline";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZK8qhsQ6FFCzGSQ/eaT/l3zSYe2UP/v/bmv8zPNwgTs=";
+  };
+
+  cargoHash = "sha256-HP03rAvGZDEQIWKGOtOdGISbU6LNJhI3eyE2GzYFcW8=";
+
+  checkFlags = [
+    # docker_integration_tests fails
+    "--skip=test_bash_3_2_57"
+    "--skip=test_bash_4_4_18"
+    "--skip=test_bash_4_4_rc1"
+    "--skip=test_bash_5_0"
+    "--skip=test_bash_5_3"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bash plugin to replace readline for a modern line editing experience";
+    homepage = "https://github.com/HalFrgrd/flyline";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ lwb-2021 ];
+  };
+})
