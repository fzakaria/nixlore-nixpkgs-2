From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tbox: init at 1.7.3
Date: Tue, 24 Jan 2023 14:22:33 +0000
Message-ID: <212435.patch.833fef05858a@nixpkgs.nixlore.dev>
In-Reply-To: <212435@nixpkgs.nixlore.dev>
References: <212435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212435/commits/833fef05858a0c09a51adb540534fdff6e5bb109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tbox/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/libraries/tbox/default.nix

diff --git a/pkgs/development/libraries/tbox/default.nix b/pkgs/development/libraries/tbox/default.nix
new file mode 100644
index 000000000000..d996edcfea1c
--- /dev/null
+++ b/pkgs/development/libraries/tbox/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, configureFlags ? [ "--demo=n" ]
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tbox";
+  version = "1.7.3";
+
+  src = fetchFromGitHub {
+    owner = "tboox";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-6SqMvwxKSiJO7Z33xx7cJoECu5AJ1gWF8ZsiERWx8DU=";
+  };
+
+  inherit configureFlags;
+
+  meta = with lib; {
+    homepage = "https://docs.tboox.org";
+    description = "A glib-like multi-platform C library";
+    platforms = platforms.unix;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ candyc1oud ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0e2d4afa6a1..ecd36b18ebdf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32877,6 +32877,8 @@ with pkgs;
 
   taskopen = callPackage ../applications/misc/taskopen { };
 
+  tbox = callPackage ../development/libraries/tbox { };
+
   tdesktop = qt6Packages.callPackage ../applications/networking/instant-messengers/telegram/tdesktop {
     abseil-cpp = abseil-cpp_202206;
   };
