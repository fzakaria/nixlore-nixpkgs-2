From: "WeebSorceress" <hello@weebsorceress.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frece: init at 1.0.6
Date: Wed, 06 Jul 2022 12:02:11 +0000
Message-ID: <180334.patch.265554f0db32@nixpkgs.nixlore.dev>
In-Reply-To: <180334@nixpkgs.nixlore.dev>
References: <180334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180334/commits/265554f0db321802911d7a629b4dd9e359cfb8d2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de0d0a2fb0dd87320ce633378a5183dfb1a56b35)
---
 pkgs/development/tools/frece/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/tools/frece/default.nix

diff --git a/pkgs/development/tools/frece/default.nix b/pkgs/development/tools/frece/default.nix
new file mode 100644
index 000000000000..2eebf2bcfbe9
--- /dev/null
+++ b/pkgs/development/tools/frece/default.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "frece";
+  version = "1.0.6";
+
+  src = fetchFromGitHub {
+    owner = "YodaEmbedding";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-CAiIqT5KuzrqbV9FVK3nZUe8MDs2KDdsKplJMI7rN9w=";
+  };
+
+  cargoSha256 = "sha256-eLN917L6l0vUWlAn3ROKrRdtyqaaMKjBQD2tEGWECUU=";
+
+  meta = with lib; {
+    description = "Maintain a database sorted by frecency (frequency + recency)";
+    homepage = "https://github.com/YodaEmbedding/frece";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ WeebSorceress ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 937b800b3d31..0163c2c14458 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -380,6 +380,8 @@ with pkgs;
 
   firefly-desktop = callPackage ../applications/misc/firefly-desktop { };
 
+  frece = callPackage ../development/tools/frece { };
+
   frugal = callPackage ../development/tools/frugal { };
 
   glade = callPackage ../development/tools/glade { };
