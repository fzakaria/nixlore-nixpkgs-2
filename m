From: "Fionera" <fionera@fionera.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mockbob: init at 2.0.0
Date: Mon, 20 Jul 2020 23:29:42 +0000
Message-ID: <93563.patch.99d05def231e@nixpkgs.nixlore.dev>
In-Reply-To: <93563@nixpkgs.nixlore.dev>
References: <93563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93563/commits/99d05def231e7db5980426de2bee5e245a09b441
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mockbob/default.nix | 23 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/misc/mockbob/default.nix

diff --git a/pkgs/applications/misc/mockbob/default.nix b/pkgs/applications/misc/mockbob/default.nix
new file mode 100644
index 000000000000..72b43e24bbd2
--- /dev/null
+++ b/pkgs/applications/misc/mockbob/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mockbob";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "j-brn";
+    repo = "mockbob";
+    rev = version;
+    sha256 = "07ygpdak4h630wvk4xjsqwphvcbrif39zkmxdagj5ic7rkahii26";
+  };
+
+  cargoSha256 = "0n94qpasvplcj1vjgqgvxg5jpczij71hfxk4mvxy9q3wa522q7mq";
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/j-brn/mockbob/tree/master";
+    description = "Convert Text to Mocking SpongeBob case <https://knowyourmeme.com/memes/mocking-spongebob>";
+    license = licenses.mit;
+    maintainers = [ maintainers.fionera ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd9da7beb222..184ac3a715b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26103,6 +26103,8 @@ in
 
   openzwave = callPackage ../development/libraries/openzwave { };
 
+  mockbob = callPackage ../applications/misc/mockbob { };
+
   mongoc = callPackage ../development/libraries/mongoc { };
 
   mongoose = callPackage ../development/libraries/science/math/mongoose {};
