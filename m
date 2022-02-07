From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: init at 2.2.5-beta
Date: Mon, 07 Feb 2022 17:02:06 +0000
Message-ID: <158489.patch.2b598a50e181@nixpkgs.nixlore.dev>
In-Reply-To: <158489@nixpkgs.nixlore.dev>
References: <158489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158489/commits/2b598a50e1816555c9ee15324ab5960332424376
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keyd/default.nix | 31 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/keyd/default.nix

diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
new file mode 100644
index 000000000000..8e4ea3b2ddfe
--- /dev/null
+++ b/pkgs/tools/inputmethods/keyd/default.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "keyd";
+  version = "2.2.5-beta";
+
+  src = fetchFromGitHub {
+    owner = "rvaiya";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-Mb5LU8xsX8H/k3yMQiaCw4BVMphxNo25HPE0sMWTD8Y=";
+  };
+
+  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rvaiya/keyd";
+    description = "A key remapping daemon for linux";
+    longDescription = ''
+      Keyd has several unique features many of which are traditionally
+      only found in custom keyboard firmware like QMK as well as some
+      which are unique to keyd.
+
+      It expects a configuration file at /etc/keyd/default.conf. For
+      more details check out the homepage.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ dit7ya ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e9f41a0506b..4fec03721614 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4292,6 +4292,8 @@ with pkgs;
 
   gebaar-libinput = callPackage ../tools/inputmethods/gebaar-libinput { };
 
+  keyd = callPackage ../tools/inputmethods/keyd { };
+
   kime = callPackage ../tools/inputmethods/kime { };
 
   libpinyin = callPackage ../development/libraries/libpinyin { };
