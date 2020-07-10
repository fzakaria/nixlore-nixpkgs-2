From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bomber: init at 19.12.3
Date: Fri, 10 Jul 2020 17:27:11 +0000
Message-ID: <92882.patch.d784094a8e52@nixpkgs.nixlore.dev>
In-Reply-To: <92882@nixpkgs.nixlore.dev>
References: <92882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92882/commits/d784094a8e52e6e5af419678fa04e5b7f531cf7a
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/bomber.nix  | 17 +++++++++++++++++
 pkgs/applications/kde/default.nix |  1 +
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/applications/kde/bomber.nix

diff --git a/pkgs/applications/kde/bomber.nix b/pkgs/applications/kde/bomber.nix
new file mode 100644
index 000000000000..bccf45fd9da4
--- /dev/null
+++ b/pkgs/applications/kde/bomber.nix
@@ -0,0 +1,17 @@
+{ mkDerivation, lib
+, libkdegames, extra-cmake-modules
+, kdeclarative, knewstuff
+}:
+
+mkDerivation {
+  name = "bomber";
+  meta = with lib; { maintainers = with maintainers; [ freezeboy ]; };
+  nativeBuildInputs = [
+    extra-cmake-modules
+  ];
+  buildInputs = [
+    kdeclarative
+    knewstuff
+    libkdegames
+  ];
+}
diff --git a/pkgs/applications/kde/default.nix b/pkgs/applications/kde/default.nix
index 82c653edda46..d51257dc01d2 100644
--- a/pkgs/applications/kde/default.nix
+++ b/pkgs/applications/kde/default.nix
@@ -74,6 +74,7 @@ let
       akregator = callPackage ./akregator.nix {};
       ark = callPackage ./ark {};
       baloo-widgets = callPackage ./baloo-widgets.nix {};
+      bomber = callPackage ./bomber.nix {};
       calendarsupport = callPackage ./calendarsupport.nix {};
       dolphin = callPackage ./dolphin.nix {};
       dolphin-plugins = callPackage ./dolphin-plugins.nix {};
