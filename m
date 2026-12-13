From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rublk: init at 0.2.19
Date: Sun, 13 Dec 2026 05:46:39 +0000
Message-ID: <601706.patch.d9b083323aa1@nixpkgs.nixlore.dev>
In-Reply-To: <601706@nixpkgs.nixlore.dev>
References: <601706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601706/commits/d9b083323aa11bf18d7914b267e2b4f7d0f44beb
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rublk/package.nix | 48 +++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ru/rublk/package.nix

diff --git a/pkgs/by-name/ru/rublk/package.nix b/pkgs/by-name/ru/rublk/package.nix
new file mode 100644
index 000000000000..28042614bd1f
--- /dev/null
+++ b/pkgs/by-name/ru/rublk/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  autoPatchelfHook,
+  ocl-icd,
+  libgcc,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rublk";
+  version = "0.2.19";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ublk-org";
+    repo = "rublk";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1fVxfVB7wg8INsqe+DNRzOz4MAD+/QXDGzlqhbCFSBk=";
+  };
+
+  cargoHash = "sha256-rWE6eAUup5W5MEYiZ8MbBzSoyo8IqtiFVGQcnSH8WCo=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+    autoPatchelfHook
+  ];
+
+  buildInputs = [ libgcc ];
+
+  runtimeDependencies = [ ocl-icd ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rust block device in userspace";
+    homepage = "https://github.com/ublk-org/rublk";
+    changelog = "https://github.com/ublk-org/rublk/releases/tag/v${finalAttrs.version}";
+    mainProgram = "rublk";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.skyesoss ];
+  };
+})
