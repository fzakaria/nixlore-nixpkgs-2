From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debugcc: init at 0.1.0-unstable-2026-07-23
Date: Sun, 13 Dec 2026 16:27:50 +0000
Message-ID: <601918.patch.ebc33bbf6f9d@nixpkgs.nixlore.dev>
In-Reply-To: <601918@nixpkgs.nixlore.dev>
References: <601918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601918/commits/ebc33bbf6f9dde0566b84f26eb3e75dc9d94b49c
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/de/debugcc/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/de/debugcc/package.nix

diff --git a/pkgs/by-name/de/debugcc/package.nix b/pkgs/by-name/de/debugcc/package.nix
new file mode 100644
index 000000000000..2b9c5c9652be
--- /dev/null
+++ b/pkgs/by-name/de/debugcc/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "debugcc";
+  version = "0.1.0-unstable-2026-07-23";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "linux-msm";
+    repo = "debugcc";
+    rev = "9d4254e95b073aec3dc8621d024f74369c2cffe4";
+    hash = "sha256-nQPgZuzpnco/MKcoO8tp3kDncN0QFCa8IeTTJsjyIC0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  mesonFlags = [ "-Ddynamic-linking=true" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=master" ];
+  };
+
+  meta = {
+    description = "Qualcomm clock and register debugging tool";
+    homepage = "https://github.com/linux-msm/debugcc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = lib.platforms.linux;
+    mainProgram = "debugcc";
+  };
+}
