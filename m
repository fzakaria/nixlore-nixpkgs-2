From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] caroline: init at 0.3.1
Date: Tue, 21 Jun 2022 15:52:46 +0000
Message-ID: <178459.patch.80b419003356@nixpkgs.nixlore.dev>
In-Reply-To: <178459@nixpkgs.nixlore.dev>
References: <178459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178459/commits/80b4190033562581cb56bf92c7f45ba6ec4d1226
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/caroline/default.nix            | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/caroline/default.nix

diff --git a/pkgs/development/libraries/caroline/default.nix b/pkgs/development/libraries/caroline/default.nix
new file mode 100644
index 000000000000..a7a6e8fe8977
--- /dev/null
+++ b/pkgs/development/libraries/caroline/default.nix
@@ -0,0 +1,34 @@
+{stdenv, lib, fetchFromGitHub, vala, meson, ninja, pkg-config, glib, libgee, gtk3}:
+
+stdenv.mkDerivation rec {
+  pname = "caroline";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "dcharles525";
+    repo = pname;
+    rev = version;
+    hash = "sha256-v423h9EC/h6B9VABhkvmYcyYXKPpvqhI8O7ZjbO637k";
+  };
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libgee
+    gtk3
+  ];
+
+  meta = with lib; {
+    description = " A simple Cairo Chart Library for GTK and Vala";
+    homepage = "https://github.com/dcharles525/Caroline";
+    maintainers = with maintainers; [ grindhold ];
+    license = licenses.mit;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4574cbb72eac..dd9ae746003e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -305,6 +305,8 @@ with pkgs;
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
+  caroline = callPackage ../development/libraries/caroline { };
+
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
   castxml = callPackage ../development/tools/castxml {
