From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gow: init at 0-unstable-2025-03-28
Date: Mon, 19 Jun 2023 11:16:39 +0000
Message-ID: <238561.patch.47263cda4343@nixpkgs.nixlore.dev>
In-Reply-To: <238561@nixpkgs.nixlore.dev>
References: <238561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238561/commits/47263cda43431b0ca656f415c56c987ac9540fa5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gow/package.nix | 48 +++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/go/gow/package.nix

diff --git a/pkgs/by-name/go/gow/package.nix b/pkgs/by-name/go/gow/package.nix
new file mode 100644
index 000000000000..9586f96ea55d
--- /dev/null
+++ b/pkgs/by-name/go/gow/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule {
+  pname = "gow";
+  version = "0-unstable-2025-03-28";
+
+  src = fetchFromGitHub {
+    owner = "mitranim";
+    repo = "gow";
+    rev = "576bf37beebc38106597ce1092f5b438027c8bdc";
+    hash = "sha256-+1u3eUwo7S7Iun98JobO9Y0nXNo8RVzKlKX5O1QCn/w=";
+  };
+
+  vendorHash = "sha256-L/GyzLH2j1rvSfsuxQ5pC8M42nxZDepuMRiGmKDS3vE=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/gow -h
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Missing watch mode for Go commands. Watch Go files and execute a command like \"go run\" or \"go test\"";
+    longDescription = ''
+      Go Watch: missing watch mode for the go command. It's invoked exactly
+      like go, but also watches Go files and reruns on changes.
+    '';
+    homepage = "https://github.com/mitranim/gow";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ jk ];
+    platforms = lib.platforms.unix;
+    mainProgram = "gow";
+  };
+}
