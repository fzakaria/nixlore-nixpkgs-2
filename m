From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim2lsp: init at 0.4.4
Date: Tue, 12 Sep 2023 07:00:36 +0000
Message-ID: <254690.patch.5aa73cb727d6@nixpkgs.nixlore.dev>
In-Reply-To: <254690@nixpkgs.nixlore.dev>
References: <254690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254690/commits/5aa73cb727d60dd3dd2bc99a18bdef856886a4ea
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim2lsp/package.nix | 34 +++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ni/nim2lsp/package.nix

diff --git a/pkgs/by-name/ni/nim2lsp/package.nix b/pkgs/by-name/ni/nim2lsp/package.nix
new file mode 100644
index 000000000000..9aba4566267a
--- /dev/null
+++ b/pkgs/by-name/ni/nim2lsp/package.nix
@@ -0,0 +1,34 @@
+{ lib, nim2Packages, fetchFromGitHub, srcOnly, nim }:
+
+nim2Packages.buildNimPackage rec {
+  pname = "nimlsp";
+  version = "0.4.4";
+  nimBinOnly = true;
+
+  src = fetchFromGitHub {
+    owner = "PMunch";
+    repo = "nimlsp";
+    rev = "v${version}";
+    sha256 = "sha256-Z67iKlL+dnRbxdFt/n/fsUcb2wpZwzPpL/G29jfCaMY=";
+  };
+
+  buildInputs = with nim2Packages; [ jsonschema asynctools ];
+
+  nimFlags = [
+    "--threads:on"
+    "-d:explicitSourcePath=${srcOnly nim2Packages.nim.passthru.nim}"
+    "-d:tempDir=/tmp"
+  ];
+
+  nimDefines = [ "nimcore" "nimsuggest" "debugCommunication" "debugLogging" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Language Server Protocol implementation for Nim";
+    homepage = "https://github.com/PMunch/nimlsp";
+    license = licenses.mit;
+    platforms = nim.meta.platforms;
+    maintainers = [ maintainers.marsam maintainers.marcusramberg ];
+  };
+}
