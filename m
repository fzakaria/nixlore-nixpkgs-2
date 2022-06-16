From: "Yisuia" <102890144+YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create default.nix
Date: Thu, 16 Jun 2022 00:45:14 +0000
Message-ID: <177821.patch.2c0379f774fd@nixpkgs.nixlore.dev>
In-Reply-To: <177821@nixpkgs.nixlore.dev>
References: <177821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177821/commits/2c0379f774fd2d51d49949b6fafb354115f1ceac
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/adw-gtk3/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/data/themes/adw-gtk3/default.nix

diff --git a/pkgs/data/themes/adw-gtk3/default.nix b/pkgs/data/themes/adw-gtk3/default.nix
new file mode 100644
index 000000000000..36a2fc94e402
--- /dev/null
+++ b/pkgs/data/themes/adw-gtk3/default.nix
@@ -0,0 +1,15 @@
+{ stdenv, fetchgit, update-nix-fetchgit }:
+stdenv.mkDerivation {
+  name = "adw-gtk3";
+  src = fetchgit {
+    url = "https://github.com/lassekongo83/adw-gtk3.git";
+    rev = "2578cc2570ca000b238376f1370417dc746488a2";
+    sha256 = "1wv86w9vvrdzppiy5isbd38h6xbs5h5ibjagwxkx0yj3iyvz5qd0";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/themes/adw-gtk3
+    cp -r * $out/share/themes/adw-gtk3
+  '';
+  passthru.updateAction = "${update-nix-fetchgit}/bin/update-nix-fetchgit *";
+}
