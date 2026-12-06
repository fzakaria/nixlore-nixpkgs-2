From: "levonk" <277861+levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prnsd: init at 0.3.8
Date: Sun, 06 Dec 2026 20:45:45 +0000
Message-ID: <598453.patch.ba2e3602924e@nixpkgs.nixlore.dev>
In-Reply-To: <598453@nixpkgs.nixlore.dev>
References: <598453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598453/commits/ba2e3602924eb776874dc5eaf9e73bf222489390
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Devin (SWE-2.1)
---
 pkgs/by-name/pr/prnsd/package.nix | 62 +++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/pr/prnsd/package.nix

diff --git a/pkgs/by-name/pr/prnsd/package.nix b/pkgs/by-name/pr/prnsd/package.nix
new file mode 100644
index 000000000000..bf394f6eef8d
--- /dev/null
+++ b/pkgs/by-name/pr/prnsd/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  perl,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "prnsd";
+  version = "0.3.8";
+
+  src = fetchFromGitHub {
+    owner = "KenAKAFrosty";
+    repo = "Prns";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eJ/r0OJPc6ZvHv1EJ2q9rk0RKqZECqFXSR+nacRIh0k=";
+  };
+
+  cargoHash = "sha256-Jijbp4RtIAU12D0SypdKC86rQ3ypeq4Zs1PSxYrgRAI=";
+
+  cargoRoot = "prnsd";
+  buildAndTestSubdir = "prnsd";
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "tokio-host"
+    "observability"
+    "tray"
+  ];
+  cargoBuildFlags = [
+    "--package"
+    "prnsd"
+    "--bin"
+    "prnsd"
+  ];
+
+  env.PRNS_BUILD_COMMIT = "f4d5dcb8ffaaa0b87e96974c4cd8676b11c7a82a";
+
+  nativeBuildInputs = [ perl ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Thin daemon host for the Personal Reticulum engine";
+    homepage = "https://reticulum.rs";
+    changelog = "https://github.com/KenAKAFrosty/Prns/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ levonk ];
+    mainProgram = "prnsd";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
