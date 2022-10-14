From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] greetd: move from os-specific/linux to applications/display-managers
Date: Fri, 14 Oct 2022 04:04:12 +0000
Message-ID: <195904.patch.3f58c33b2436@nixpkgs.nixlore.dev>
In-Reply-To: <195904@nixpkgs.nixlore.dev>
References: <195904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195904/commits/3f58c33b2436b02d202d35413b294aa9324b5d71
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/greetd/default.nix       | 51 +++++++++++++++++++
 pkgs/os-specific/linux/greetd/default.nix     | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 52 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/applications/display-managers/greetd/default.nix
 delete mode 100644 pkgs/os-specific/linux/greetd/default.nix

diff --git a/pkgs/applications/display-managers/greetd/default.nix b/pkgs/applications/display-managers/greetd/default.nix
new file mode 100644
index 000000000000..744b43f6f8aa
--- /dev/null
+++ b/pkgs/applications/display-managers/greetd/default.nix
@@ -0,0 +1,51 @@
+{ rustPlatform
+, lib
+, fetchFromSourcehut
+, pam
+, scdoc
+, installShellFiles
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "greetd";
+  version = "0.8.0";
+
+  src = fetchFromSourcehut {
+    owner = "~kennylevinsen";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-20D6HanUeAc0S9czkNJFmhsrfEqodpafkHsmwKccrHQ=";
+  };
+
+  cargoHash = "sha256-8nMQ81Y0DnPs9WmxNASlcjTEVw5lh+nZtZ7vmmBCu2g=";
+
+  nativeBuildInputs = [
+    scdoc
+    installShellFiles
+  ];
+
+  buildInputs = [
+    pam
+  ];
+
+  postInstall = ''
+    for f in man/*; do
+      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
+      rm "$f"
+    done
+    installManPage man/*
+  '';
+
+  meta = with lib; {
+    description = "Minimal and flexible login manager daemon";
+    longDescription = ''
+      greetd is a minimal and flexible login manager daemon
+      that makes no assumptions about what you want to launch.
+      Comes with agreety, a simple, text-based greeter.
+    '';
+    homepage = "https://sr.ht/~kennylevinsen/greetd/";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ luc65r ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/greetd/default.nix b/pkgs/os-specific/linux/greetd/default.nix
deleted file mode 100644
index 744b43f6f8aa..000000000000
--- a/pkgs/os-specific/linux/greetd/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ rustPlatform
-, lib
-, fetchFromSourcehut
-, pam
-, scdoc
-, installShellFiles
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "greetd";
-  version = "0.8.0";
-
-  src = fetchFromSourcehut {
-    owner = "~kennylevinsen";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-20D6HanUeAc0S9czkNJFmhsrfEqodpafkHsmwKccrHQ=";
-  };
-
-  cargoHash = "sha256-8nMQ81Y0DnPs9WmxNASlcjTEVw5lh+nZtZ7vmmBCu2g=";
-
-  nativeBuildInputs = [
-    scdoc
-    installShellFiles
-  ];
-
-  buildInputs = [
-    pam
-  ];
-
-  postInstall = ''
-    for f in man/*; do
-      scdoc < "$f" > "$(sed 's/-\([0-9]\)\.scd$/.\1/' <<< "$f")"
-      rm "$f"
-    done
-    installManPage man/*
-  '';
-
-  meta = with lib; {
-    description = "Minimal and flexible login manager daemon";
-    longDescription = ''
-      greetd is a minimal and flexible login manager daemon
-      that makes no assumptions about what you want to launch.
-      Comes with agreety, a simple, text-based greeter.
-    '';
-    homepage = "https://sr.ht/~kennylevinsen/greetd/";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ luc65r ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df2dfd32e44e..936716842c4f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28166,11 +28166,11 @@ with pkgs;
   grandorgue = callPackage ../applications/audio/grandorgue { };
 
   greetd = recurseIntoAttrs {
-    greetd = callPackage ../os-specific/linux/greetd { };
     gtkgreet = callPackage ../os-specific/linux/gtkgreet { };
     dlm = callPackage ../os-specific/linux/dlm { };
     wlgreet = callPackage ../os-specific/linux/wlgreet { };
     tuigreet = callPackage ../os-specific/linux/tuigreet { };
+    greetd = callPackage ../applications/display-managers/greetd { };
   };
 
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict {
