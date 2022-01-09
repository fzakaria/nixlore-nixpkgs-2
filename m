From: "yuu" <yuuyin@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] moda
Date: Sun, 09 Jan 2022 21:23:17 +0000
Message-ID: <154188.patch.d1001a593f62@nixpkgs.nixlore.dev>
In-Reply-To: <154188@nixpkgs.nixlore.dev>
References: <154188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154188/commits/d1001a593f62ac569484674f46982fd6f1e063b9
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/engineering/moda/default.nix      | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/science/engineering/moda/default.nix

diff --git a/pkgs/applications/science/engineering/moda/default.nix b/pkgs/applications/science/engineering/moda/default.nix
new file mode 100644
index 000000000000..9c2b6078edfa
--- /dev/null
+++ b/pkgs/applications/science/engineering/moda/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, swt_jdk8
+, gtk
+}:
+
+let
+  swt-jdk8-gtk3 = swt_jdk8.overrideAttrs (oldAttrs: {
+    gtk = gtk;
+  });
+in stdenv.mkDerivation rec {
+  pname = "moda";
+  version = "0.0.1";
+
+  # src = fetchFromGitHub {
+  #   owner = "CHANGE";
+  #   repo = pname;
+  #   rev = version;
+  #   sha256 = "0000000000000000000000000000000000000000000000000000";
+  # };
+
+  buildInputs = [
+    swt-jdk8-gtk3
+  ];
+
+  meta = with lib; {
+    description = "CHANGE";
+    homepage = "https://github.com/CHANGE/CHANGE";
+    license = licenses.CHANGE;
+    maintainers = with maintainers; [  ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d2d4ad9b778..e9d562e4232d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35855,6 +35855,8 @@ with pkgs;
     gtk = lib.getDev gtk3;
   };
   
+  moda = callPackage ../applications/science/engineering/moda {
+    gtk = lib.getDev gtk3;
   };
 
   strictdoc = python3.pkgs.callPackage ../applications/science/engineering/strictdoc { };
