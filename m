From: "Taha" <tgharib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyd: init at 2.2.7-beta
Date: Sun, 17 Apr 2022 14:49:03 +0000
Message-ID: <169057.patch.1c7b44d89f31@nixpkgs.nixlore.dev>
In-Reply-To: <169057@nixpkgs.nixlore.dev>
References: <169057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169057/commits/1c7b44d89f3141745cbdca251ec3aa7b879502ee
X-GitHub-Login: tgharib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/keyd/default.nix | 30 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/keyd/default.nix

diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
new file mode 100644
index 000000000000..5b3e402a7203
--- /dev/null
+++ b/pkgs/tools/inputmethods/keyd/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchFromGitHub, stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "keyd";
+  version = "2.2.7-beta";
+
+  src = fetchFromGitHub {
+    owner = "rvaiya";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-G84NbhG0EjEPCZSbgCKzc2VJ+YcW7QWlniRWqOULemU=";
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
+      It expects a configuration file at /etc/keyd/default.conf. For
+      more details check out the homepage.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ taha ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 632488d02306..fe108bcd1f7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4394,6 +4394,8 @@ with pkgs;
 
   gebaar-libinput = callPackage ../tools/inputmethods/gebaar-libinput { };
 
+  keyd = callPackage ../tools/inputmethods/keyd { };
+
   kime = callPackage ../tools/inputmethods/kime { };
 
   libpinyin = callPackage ../development/libraries/libpinyin { };
