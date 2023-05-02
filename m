From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sophus: init at 1.22.10
Date: Tue, 02 May 2023 02:24:23 +0000
Message-ID: <229391.patch.9730f2740710@nixpkgs.nixlore.dev>
In-Reply-To: <229391@nixpkgs.nixlore.dev>
References: <229391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229391/commits/9730f2740710155714587f5c607c1175c467eb4a
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sophus/default.nix | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/sophus/default.nix

diff --git a/pkgs/development/libraries/sophus/default.nix b/pkgs/development/libraries/sophus/default.nix
new file mode 100644
index 000000000000..65c464daded3
--- /dev/null
+++ b/pkgs/development/libraries/sophus/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, eigen
+, fmt
+}:
+
+stdenv.mkDerivation {
+  name = "sophus";
+  version = "1.22.10";
+  nativeBuildInputs = [cmake];
+  buildInputs = [eigen fmt];
+  src = fetchFromGitHub {
+    owner = "strasdat";
+    repo = "Sophus";
+    rev = "1.22.10";
+    hash = "sha256-TNuUoL9r1s+kGE4tCOGFGTDv1sLaHJDUKa6c9x41Z7w=";
+  };
+  meta = with lib; {
+    homepage = "https://github.com/strasdat/Sophus";
+    description = "C++ implementation of Lie Groups using Eigen";
+    license = licenses.mit;
+    maintainers = with maintainers; [ acowley ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4aad7709039..9415d1753195 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23360,6 +23360,8 @@ with pkgs;
 
   sope = callPackage ../development/libraries/sope { };
 
+  sophus = callPackage ../development/libraries/sophus { };
+
   sord = callPackage ../development/libraries/sord { };
 
   soundtouch = callPackage ../development/libraries/soundtouch {};
