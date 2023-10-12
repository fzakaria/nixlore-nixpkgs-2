From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anonsurf: init at 3.1.7
Date: Thu, 12 Oct 2023 11:04:34 +0000
Message-ID: <260664.patch.09c698692d0f@nixpkgs.nixlore.dev>
In-Reply-To: <260664@nixpkgs.nixlore.dev>
References: <260664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260664/commits/09c698692d0f7978bdf356d85f1220ef3df79113
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anonsurf/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/an/anonsurf/package.nix

diff --git a/pkgs/by-name/an/anonsurf/package.nix b/pkgs/by-name/an/anonsurf/package.nix
new file mode 100644
index 000000000000..c246fe224f3a
--- /dev/null
+++ b/pkgs/by-name/an/anonsurf/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, nimPackages
+, stdenv
+, fetchFromGitHub
+}:
+
+stdenv.mkDerivation rec {
+  pname = "anonsurf";
+  version = "3.1.7";
+
+  src = fetchFromGitHub {
+    owner = "ParrotSec";
+    repo = "anonsurf";
+    rev = version;
+    hash = "sha256-nFgAIgDTp4ZtQON1C6Dy91dMO4ZOhg79o3rd8ccmnaI=";
+  };
+
+  nativeBuildInputs = [
+    nimPackages.nim
+  ];
+  buildInputs = [
+    nimPackages.gintro
+  ];
+
+  meta = {
+    description = "Parrot anonymous mode";
+    homepage = "https://github.com/ParrotSec/anonsurf";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ eclairevoyant ];
+    mainProgram = "";
+    platforms = lib.platforms.all;
+  };
+}
