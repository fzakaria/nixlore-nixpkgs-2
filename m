From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] clipman: rename from tools/misc to tools/wayland
Date: Tue, 16 Feb 2021 15:38:48 +0000
Message-ID: <113319.patch.7f3c4b5df206@nixpkgs.nixlore.dev>
In-Reply-To: <113319@nixpkgs.nixlore.dev>
References: <113319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113319/commits/7f3c4b5df206656f05c3b2c55159a3bf721e3d18
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/clipman/default.nix    | 32 ----------------------
 pkgs/tools/wayland/clipman/default.nix | 37 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +-
 3 files changed, 38 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/tools/misc/clipman/default.nix
 create mode 100644 pkgs/tools/wayland/clipman/default.nix

diff --git a/pkgs/tools/misc/clipman/default.nix b/pkgs/tools/misc/clipman/default.nix
deleted file mode 100644
index 80a0afe68d36..000000000000
--- a/pkgs/tools/misc/clipman/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ buildGoModule, fetchFromGitHub, lib, wl-clipboard, makeWrapper }:
-
-buildGoModule rec {
-  pname = "clipman";
-  version = "1.5.2";
-
-  src = fetchFromGitHub {
-    owner = "yory8";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1lf5fbzplyc1mpdqgfwbrn8m5568vhjf48580fvvfgbhz6zcil8n";
-  };
-
-  vendorSha256 = "18jw4z0lcrh00yjr3qdkgvlrpfwqbsm0ncz7fp1h72pzkh41byv7";
-
-  doCheck = false;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/clipman \
-      --prefix PATH : ${lib.makeBinPath [ wl-clipboard ]}
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/yory8/clipman";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ma27 ];
-    description = "A simple clipboard manager for Wayland";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/tools/wayland/clipman/default.nix b/pkgs/tools/wayland/clipman/default.nix
new file mode 100644
index 000000000000..3a2c2ca6015c
--- /dev/null
+++ b/pkgs/tools/wayland/clipman/default.nix
@@ -0,0 +1,37 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, wl-clipboard
+, makeWrapper
+}:
+
+buildGoModule rec {
+  pname = "clipman";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "yory8";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1lf5fbzplyc1mpdqgfwbrn8m5568vhjf48580fvvfgbhz6zcil8n";
+  };
+
+  vendorSha256 = "18jw4z0lcrh00yjr3qdkgvlrpfwqbsm0ncz7fp1h72pzkh41byv7";
+
+  doCheck = false;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/clipman \
+      --prefix PATH : ${lib.makeBinPath [ wl-clipboard ]}
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/yory8/clipman";
+    description = "A simple clipboard manager for Wayland";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ma27 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d70c6f9bda07..e9bf3f79b6cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1964,7 +1964,7 @@ in
 
   chntpw = callPackage ../tools/security/chntpw { };
 
-  clipman = callPackage ../tools/misc/clipman { };
+  clipman = callPackage ../tools/wayland/clipman { };
 
   clipster = callPackage ../tools/misc/clipster { };
 
