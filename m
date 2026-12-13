From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbeehive: init at 0.12.1
Date: Sun, 13 Dec 2026 01:22:15 +0000
Message-ID: <601627.patch.a618161c1df8@nixpkgs.nixlore.dev>
In-Reply-To: <601627@nixpkgs.nixlore.dev>
References: <601627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601627/commits/a618161c1df8280770cd3f3d7bf2edaec78a347e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jb <42501418+MachXNU@users.noreply.github.com>
(cherry picked from commit acd211d21e8058ea38a15e25cd2188b86711758f)
---
 pkgs/by-name/us/usbeehive/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/us/usbeehive/package.nix

diff --git a/pkgs/by-name/us/usbeehive/package.nix b/pkgs/by-name/us/usbeehive/package.nix
new file mode 100644
index 000000000000..803483f04fb3
--- /dev/null
+++ b/pkgs/by-name/us/usbeehive/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  udev,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "usbeehive";
+  version = "0.12.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "abrauchli";
+    repo = "usbeehive";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zaGUIs/A6UXlsK8uSsMrsdTzQFfCDpsEmJB+lz2O7Pg=";
+  };
+
+  cargoHash = "sha256-4JO9WaVYvBBCt3hVdigMhXrtVOM5t7ZEvVgsOESTVhw=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    udev
+  ];
+
+  passthru.tests.dbus = finalAttrs.finalPackage.overrideAttrs {
+    cargoBuildNoDefaultFeatures = true;
+    cargoBuildFeatures = [ "dbus" ];
+    cargoCheckNoDefaultFeatures = true;
+    cargoCheckFeatures = [ "dbus" ];
+  };
+
+  meta = {
+    description = "Tells you what each USB device on Linux can actually do";
+    homepage = "https://github.com/abrauchli/usbeehive";
+    changelog = "https://github.com/abrauchli/usbeehive/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "usbeehive";
+    maintainers = with lib.maintainers; [ toasteruwu ];
+  };
+})
