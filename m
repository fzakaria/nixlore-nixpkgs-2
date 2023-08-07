From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] readexe: init at 0.1.3
Date: Mon, 07 Aug 2023 19:08:08 +0000
Message-ID: <247799.patch.9e40f2f5c35a@nixpkgs.nixlore.dev>
In-Reply-To: <247799@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799/commits/9e40f2f5c35aaaf10bdabca7d2281d053b3e470c
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readexe/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/re/readexe/package.nix

diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
new file mode 100644
index 000000000000..eeee7a7e27bb
--- /dev/null
+++ b/pkgs/by-name/re/readexe/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "readexe";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "segin";
+    repo = "readexe";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-CT1EZQ3t7+5onmcUz5yGxDI24dyelUwYZFcL8YWZgPw=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  meta = with lib; {
+    description = "Reads out structural information on Microsoft .exe formats";
+    homepage = "https://github.com/segin/readexe";
+    license = with licenses; [
+      isc
+      bsd3
+    ];
+    maintainers = with maintainers; [ evils ];
+    mainProgram = "readexe";
+  };
+})
