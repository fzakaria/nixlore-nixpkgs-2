From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] lomiri-click
Date: Wed, 21 Dec 2022 09:26:05 +0000
Message-ID: <207080.patch.8997697bbf84@nixpkgs.nixlore.dev>
In-Reply-To: <207080@nixpkgs.nixlore.dev>
References: <207080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207080/commits/8997697bbf844ec28474a1570a8421dee3013d2d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/core/lomiri-click/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/core/lomiri-click/default.nix

diff --git a/pkgs/desktops/lomiri/core/lomiri-click/default.nix b/pkgs/desktops/lomiri/core/lomiri-click/default.nix
new file mode 100644
index 000000000000..4ab5d887bf8c
--- /dev/null
+++ b/pkgs/desktops/lomiri/core/lomiri-click/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, pkgs
+, stdenv
+, fetchFromGitLab
+, autoconf
+, automake
+, perl
+, libtool
+, vala
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lomiri-click";
+  version = "unstable-2022-10-27";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "ubports";
+    repo = "development/core/click";
+    rev = "e41fec1f635b70a746fb3c6c1ed2b5c3980c01c3";
+    sha256 = "sha256-xKoFnwREYRE7pyeNk4xu5fXAvLBuYGxQhOIaOwoGA2I=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+  ];
+
+  buildInputs = [
+    perl
+    libtool
+    vala
+  ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  meta = with lib; {
+    description = "Lomiri API library";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-api";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ad074ffacc3..8508d4906740 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9323,6 +9323,7 @@ with pkgs;
   lomiri = libsForQt5.callPackage ../desktops/lomiri { };
   lomiri-api = callPackage ../desktops/lomiri/core/lomiri-api { };
   lomiri-app-launch = callPackage ../desktops/lomiri/core/lomiri-app-launch { };
+  lomiri-click = callPackage ../desktops/lomiri/core/lomiri-click { };
 
   longview = callPackage ../servers/monitoring/longview { };
 
