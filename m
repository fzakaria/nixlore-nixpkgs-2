From: "Josh Holland" <josh@inv.alid.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ringing-lib: init at 0-unstable-2024-05-31
Date: Fri, 13 Jan 2023 17:24:34 +0000
Message-ID: <210560.patch.11d823f2865b@nixpkgs.nixlore.dev>
In-Reply-To: <210560@nixpkgs.nixlore.dev>
References: <210560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210560/commits/11d823f2865b6b6fa55442a9feebb545dc8c87be
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ringing-lib/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ri/ringing-lib/package.nix

diff --git a/pkgs/by-name/ri/ringing-lib/package.nix b/pkgs/by-name/ri/ringing-lib/package.nix
new file mode 100644
index 000000000000..14ec2b4d7b57
--- /dev/null
+++ b/pkgs/by-name/ri/ringing-lib/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  autoreconfHook,
+  pkg-config,
+  readline,
+  xercesc,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ringing-lib";
+  version = "0-unstable-2024-05-31";
+
+  src = fetchFromGitHub {
+    owner = "ringing-lib";
+    repo = "ringing-lib";
+    rev = "4f791c559743499589d66dc44266cd681f6901de";
+    hash = "sha256-+P2x2ywk7Ev7GacfUONusVHjlE6bIVBeJasjlcw5kTU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    readline
+    xercesc
+  ];
+
+  doCheck = true;
+
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  meta = {
+    description = "Library of C++ classes and utilities for change ringing";
+    homepage = "https://ringing-lib.github.io/";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ jshholland ];
+    platforms = lib.platforms.linux;
+  };
+})
