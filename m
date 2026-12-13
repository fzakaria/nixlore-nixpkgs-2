From: "Dmitry Alekhine" <dmfr2021y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcom-va-driver: init at 1.2.0
Date: Sun, 13 Dec 2026 17:21:35 +0000
Message-ID: <601933.patch.287185c1dc7c@nixpkgs.nixlore.dev>
In-Reply-To: <601933@nixpkgs.nixlore.dev>
References: <601933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601933/commits/287185c1dc7c9138a5476791fa443ecf5dd7bb68
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dmitry Alekhine <dmfr2021y@gmail.com>
---
 pkgs/by-name/qc/qcom-va-driver/package.nix | 73 ++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/qc/qcom-va-driver/package.nix

diff --git a/pkgs/by-name/qc/qcom-va-driver/package.nix b/pkgs/by-name/qc/qcom-va-driver/package.nix
new file mode 100644
index 000000000000..08a9c0125d7e
--- /dev/null
+++ b/pkgs/by-name/qc/qcom-va-driver/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  glslang,
+  libva,
+  libdrm,
+  libglvnd,
+  libgbm,
+  vulkan-headers,
+  vulkan-loader,
+  ffmpeg-headless,
+  gst_all_1,
+  nix-update-script,
+  withHardwareTests ? false,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qcom-va-driver";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "radxa-pkg";
+    repo = "qcom-va-driver";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wIDy3Jd/9KNZWit1QMeVOqt0cGK+0uizjT+O3P+XUEU=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    glslang
+  ];
+
+  buildInputs = [
+    libva
+    libdrm
+    libglvnd
+    libgbm
+    vulkan-headers
+    vulkan-loader
+  ]
+  ++ lib.optionals withHardwareTests [
+    ffmpeg-headless
+    gst_all_1.gst-plugins-base
+  ];
+
+  mesonFlags = [
+    "-Dgpu_copy=enabled"
+    "-Dcdsp_vpp=disabled"
+    "-Dvulkan_vpp=enabled"
+    "-Dtests=${lib.boolToString withHardwareTests}"
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VA-API driver for Qualcomm Iris video hardware";
+    homepage = "https://github.com/radxa-pkg/qcom-va-driver";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dmfrpro ];
+    platforms = [ "aarch64-linux" ];
+  };
+})
