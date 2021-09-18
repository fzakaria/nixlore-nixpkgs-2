From: "JST" <steinbach_j@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyradio: moved package folder
Date: Sat, 18 Sep 2021 12:11:01 +0000
Message-ID: <138414.patch.647a5f636b22@nixpkgs.nixlore.dev>
In-Reply-To: <138414@nixpkgs.nixlore.dev>
References: <138414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138414/commits/647a5f636b225ed996966d5c38763c43f6f40e8a
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyradio is an end-user-application to listen to music and should be
placed in the 'audio' folder, where all the similar applications are
stored. It currently resides in the 'radio' folder, which mainly contains
applications in the realm of signal processing and software-radio.

See #137905.
---
 pkgs/applications/audio/pyradio/default.nix | 24 +++++++++++++++++++++
 pkgs/applications/radio/pyradio/default.nix | 24 ---------------------
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 25 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/audio/pyradio/default.nix
 delete mode 100644 pkgs/applications/radio/pyradio/default.nix

diff --git a/pkgs/applications/audio/pyradio/default.nix b/pkgs/applications/audio/pyradio/default.nix
new file mode 100644
index 000000000000..ec937565aa24
--- /dev/null
+++ b/pkgs/applications/audio/pyradio/default.nix
@@ -0,0 +1,24 @@
+{ lib, python3Packages, fetchFromGitHub }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pyradio";
+  version = "0.8.9.9";
+
+  src = fetchFromGitHub {
+    owner = "coderholic";
+    repo = pname;
+    rev = version;
+    sha256 = "04asw5alkkf2q5iixswarj6ddb0y4a6ixm7cckl6204jiyxpv6kc";
+  };
+
+  checkPhase = ''
+    $out/bin/pyradio --help
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.coderholic.com/pyradio/";
+    description = "Curses based internet radio player";
+    license = licenses.mit;
+    maintainers = with maintainers; [ contrun ];
+  };
+}
diff --git a/pkgs/applications/radio/pyradio/default.nix b/pkgs/applications/radio/pyradio/default.nix
deleted file mode 100644
index ec937565aa24..000000000000
--- a/pkgs/applications/radio/pyradio/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, python3Packages, fetchFromGitHub }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pyradio";
-  version = "0.8.9.9";
-
-  src = fetchFromGitHub {
-    owner = "coderholic";
-    repo = pname;
-    rev = version;
-    sha256 = "04asw5alkkf2q5iixswarj6ddb0y4a6ixm7cckl6204jiyxpv6kc";
-  };
-
-  checkPhase = ''
-    $out/bin/pyradio --help
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.coderholic.com/pyradio/";
-    description = "Curses based internet radio player";
-    license = licenses.mit;
-    maintainers = with maintainers; [ contrun ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67c75abd5945..1640bfc4c7e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13061,7 +13061,7 @@ with pkgs;
   pipewire = callPackage ../development/libraries/pipewire {};
   pipewire_0_2 = callPackage ../development/libraries/pipewire/0.2.nix {};
 
-  pyradio = callPackage ../applications/radio/pyradio {};
+  pyradio = callPackage ../applications/audio/pyradio {};
 
   pyrex = pyrex095;
 
