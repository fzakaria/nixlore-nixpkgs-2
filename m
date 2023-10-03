From: "Spencer Heywood" <github@heywoodlh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetporch init: unstable-2023-10-16
Date: Tue, 03 Oct 2023 23:52:22 +0000
Message-ID: <258879.patch.e50000dbd6dc@nixpkgs.nixlore.dev>
In-Reply-To: <258879@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879/commits/e50000dbd6dccc6550bd38fba9fdd52210fe5338
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 pkgs/by-name/je/jetporch/package.nix | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/je/jetporch/package.nix

diff --git a/pkgs/by-name/je/jetporch/package.nix b/pkgs/by-name/je/jetporch/package.nix
new file mode 100644
index 000000000000..ec970bab0da3
--- /dev/null
+++ b/pkgs/by-name/je/jetporch/package.nix
@@ -0,0 +1,44 @@
+{ lib,
+  rustPlatform,
+  fetchFromSourcehut,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "jetporch";
+  version = "unstable-2023-10-16";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  src = fetchFromSourcehut {
+    owner = "~mpdehaan";
+    repo = "jetporch";
+    rev = "6ca8a26c0514a31c359bad081ef55980dd509912";
+    hash = "sha256-ih3ZUBWPVrpg8NVDvj+bp4R8horUwB05SzoUMYPFN/E=";
+  };
+
+  preBuild = ''
+    echo "pub const GIT_VERSION: &str  = \"${version}\";" >> src/cli/version.rs
+    echo "pub const GIT_BRANCH: &str  = \"nixpkgs\";" >> src/cli/version.rs
+    echo "pub const BUILD_TIME: &str  = \"Thu Jan  1 00:00:00 UTC 1970\";" >> src/cli/version.rs
+  '';
+
+  cargoHash = "sha256-agByCEpqD8z6jQGsKAZgB0X+I4umgNd3dyhIFlUS/vQ=";
+
+  meta = with lib; {
+    homepage = "https://www.jetporch.com";
+    description = "Jet is a general-purpose, community-driven IT automation platform for configuration, deployment, orchestration, patching, and arbitrary task execution workflows";
+    sourceProvenance = with sourceTypes; [ fromSource ];
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [
+      heywoodlh
+    ];
+  };
+}
