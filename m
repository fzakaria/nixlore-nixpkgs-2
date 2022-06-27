From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] lf: move to applications/file-managers
Date: Mon, 27 Jun 2022 03:17:54 +0000
Message-ID: <179279.patch.aa1742748425@nixpkgs.nixlore.dev>
In-Reply-To: <179279@nixpkgs.nixlore.dev>
References: <179279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179279/commits/aa1742748425e3988717ce0e562232139881d506
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/file-managers/lf/default.nix | 40 +++++++++++++++++++
 pkgs/tools/misc/lf/default.nix                | 40 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 41 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/applications/file-managers/lf/default.nix
 delete mode 100644 pkgs/tools/misc/lf/default.nix

diff --git a/pkgs/applications/file-managers/lf/default.nix b/pkgs/applications/file-managers/lf/default.nix
new file mode 100644
index 000000000000..dd267e7ce4d0
--- /dev/null
+++ b/pkgs/applications/file-managers/lf/default.nix
@@ -0,0 +1,40 @@
+{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
+
+buildGoModule rec {
+  pname = "lf";
+  version = "27";
+
+  src = fetchFromGitHub {
+    owner = "gokcehan";
+    repo = "lf";
+    rev = "r${version}";
+    hash = "sha256-CrtVw3HhrC+D3c4ltHX8FSQnDvBpQJ890oJHoD6qPt4=";
+  };
+
+  vendorSha256 = "sha256-evkQT624EGj6MUwx3/ajdIbUMYjA1QyOnIQFtTLt0Yo=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" "-X main.gVersion=r${version}" ];
+
+  postInstall = ''
+    install -D --mode=444 lf.desktop $out/share/applications/lf.desktop
+    installManPage lf.1
+    installShellCompletion etc/lf.{bash,zsh,fish}
+  '';
+
+  meta = with lib; {
+    description = "A terminal file manager written in Go and heavily inspired by ranger";
+    longDescription = ''
+      lf (as in "list files") is a terminal file manager written in Go. It is
+      heavily inspired by ranger with some missing and extra features. Some of
+      the missing features are deliberately omitted since it is better if they
+      are handled by external tools.
+    '';
+    homepage = "https://godoc.org/github.com/gokcehan/lf";
+    changelog = "https://github.com/gokcehan/lf/releases/tag/r${version}";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/tools/misc/lf/default.nix b/pkgs/tools/misc/lf/default.nix
deleted file mode 100644
index dd267e7ce4d0..000000000000
--- a/pkgs/tools/misc/lf/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ buildGoModule, fetchFromGitHub, lib, installShellFiles }:
-
-buildGoModule rec {
-  pname = "lf";
-  version = "27";
-
-  src = fetchFromGitHub {
-    owner = "gokcehan";
-    repo = "lf";
-    rev = "r${version}";
-    hash = "sha256-CrtVw3HhrC+D3c4ltHX8FSQnDvBpQJ890oJHoD6qPt4=";
-  };
-
-  vendorSha256 = "sha256-evkQT624EGj6MUwx3/ajdIbUMYjA1QyOnIQFtTLt0Yo=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" "-X main.gVersion=r${version}" ];
-
-  postInstall = ''
-    install -D --mode=444 lf.desktop $out/share/applications/lf.desktop
-    installManPage lf.1
-    installShellCompletion etc/lf.{bash,zsh,fish}
-  '';
-
-  meta = with lib; {
-    description = "A terminal file manager written in Go and heavily inspired by ranger";
-    longDescription = ''
-      lf (as in "list files") is a terminal file manager written in Go. It is
-      heavily inspired by ranger with some missing and extra features. Some of
-      the missing features are deliberately omitted since it is better if they
-      are handled by external tools.
-    '';
-    homepage = "https://godoc.org/github.com/gokcehan/lf";
-    changelog = "https://github.com/gokcehan/lf/releases/tag/r${version}";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14a7e65fc1f6..24ff767786b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7670,7 +7670,7 @@ with pkgs;
 
   less = callPackage ../tools/misc/less { };
 
-  lf = callPackage ../tools/misc/lf {};
+  lf = callPackage ../applications/file-managers/lf { };
 
   lha = callPackage ../tools/archivers/lha { };
 
