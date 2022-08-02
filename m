From: =?utf-8?q?Benjamin_Gro=C3=9Fe?= <ste3ls@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pista: init at unstable-2021-12-15
Date: Tue, 02 Aug 2022 08:02:11 +0000
Message-ID: <184768.patch.5414fc0e6d65@nixpkgs.nixlore.dev>
In-Reply-To: <184768@nixpkgs.nixlore.dev>
References: <184768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184768/commits/5414fc0e6d651274e9ebf84b8a92b7d134e6214d
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a simple {bash, zsh} prompt for programmers

Co-authored-by: Sebastián Mancilla <smancill@smancill.dev>
---
 pkgs/by-name/pi/pista/package.nix | 35 +++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pi/pista/package.nix

diff --git a/pkgs/by-name/pi/pista/package.nix b/pkgs/by-name/pi/pista/package.nix
new file mode 100644
index 000000000000..23c4ace9977b
--- /dev/null
+++ b/pkgs/by-name/pi/pista/package.nix
@@ -0,0 +1,35 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  darwin,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "pista";
+  version = "unstable-2023-02-20";
+
+  src = fetchFromGitHub {
+    owner = "oppiliappan";
+    repo = "pista";
+    rev = "378535f3e7e138110b6225616e0dc61066a5605a";
+    hash = "sha256-FlWDKz5B/sC+VCtJNmtCJTkxzeOJOMT9gZlG6UVGzKU=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-ADollmF60nJN8tnOZRCi755enFhf6A6M/1xqow9z110=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Security
+    zlib
+  ];
+
+  meta = {
+    description = "Simple {bash, zsh} prompt for programmers";
+    homepage = "https://github.com/oppiliappan/pista";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ benjajaja ];
+  };
+}
