From: "Carlos A Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prosemd-lsp: init at 0.1.0
Date: Tue, 28 Mar 2023 03:46:34 +0000
Message-ID: <223488.patch.5f81e0f316f2@nixpkgs.nixlore.dev>
In-Reply-To: <223488@nixpkgs.nixlore.dev>
References: <223488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223488/commits/5f81e0f316f2a4189a1a5a53f50a7061b0022b29
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos A Becker <caarlos0@users.noreply.github.com>
---
 .../tools/misc/prosemd-lsp/default.nix        | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/misc/prosemd-lsp/default.nix

diff --git a/pkgs/development/tools/misc/prosemd-lsp/default.nix b/pkgs/development/tools/misc/prosemd-lsp/default.nix
new file mode 100644
index 000000000000..c9eff0f11723
--- /dev/null
+++ b/pkgs/development/tools/misc/prosemd-lsp/default.nix
@@ -0,0 +1,25 @@
+{ lib, rustPlatform, fetchFromGitHub, nix-update-script }:
+rustPlatform.buildRustPackage rec {
+  pname = "prosemd-lsp";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "kitten";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "FnAf7+1tDho0Fbhsd6XXxnNADVwEwY13rXjrUbGqLdQ=";
+  };
+
+  cargoSha256 = "1KE84o/KDkDMwlxqeDQmniBL6mDE1RSWG5J8nTvBwa4=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description =
+      "An experimental proofreading and linting language server for markdown files";
+    homepage = "https://github.com/kitten/prosemd-lsp";
+    license = licenses.lgpl21;
+    platforms = platforms.all;
+    maintainers = [ maintainers.caarlos0 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ca340f435fa..fe5fbafe7965 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23074,6 +23074,8 @@ with pkgs;
     buildPythonApplication click future six;
   };
 
+  prosemd-lsp = callPackage ../development/tools/misc/prosemd-lsp {};
+
   pru = callPackage ../tools/text/pru { };
 
   prospector = callPackage ../development/tools/prospector { };
