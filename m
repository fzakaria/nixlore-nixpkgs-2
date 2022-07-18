From: "Louis Pearson" <opensource@louispearson.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mopidy-bandcamp init at 1.1.5
Date: Mon, 18 Jul 2022 20:48:07 +0000
Message-ID: <182010.patch.61b0cd2d13e5@nixpkgs.nixlore.dev>
In-Reply-To: <182010@nixpkgs.nixlore.dev>
References: <182010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182010/commits/61b0cd2d13e5a88ea175f762212d24246f3b4ebc
X-GitHub-Login: desttinghim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/bandcamp.nix | 19 +++++++++++++++++++
 pkgs/applications/audio/mopidy/default.nix  |  2 ++
 pkgs/top-level/all-packages.nix             |  1 +
 3 files changed, 22 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy/bandcamp.nix

diff --git a/pkgs/applications/audio/mopidy/bandcamp.nix b/pkgs/applications/audio/mopidy/bandcamp.nix
new file mode 100644
index 000000000000..a28f1cca36ba
--- /dev/null
+++ b/pkgs/applications/audio/mopidy/bandcamp.nix
@@ -0,0 +1,19 @@
+{ lib, python3Packages, mopidy }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "Mopidy-Bandcamp";
+  version = "1.1.5";
+  src = python3Packages.fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-wg9zcOKfZQRhpyA1Cu5wvdwKpmrlcr2m9mrqBHgUXAQ=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [ mopidy pykka ];
+
+  meta = with lib; {
+    description = "Mopidy extension for playing music from bandcamp";
+    homepage = "https://github.com/impliedchaos/mopidy-bandcamp";
+    license = licenses.mit;
+    maintainers = with maintainers; [ desttinghim ];
+  };
+}
diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index 971b226bc81d..cd8446ffb6f6 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -7,6 +7,8 @@ lib.makeScope newScope (self: with self; {
 
   mopidy = callPackage ./mopidy.nix { };
 
+  mopidy-bandcamp = callPackage ./bandcamp.nix { };
+
   mopidy-iris = callPackage ./iris.nix { };
 
   mopidy-local = callPackage ./local.nix { };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c4c46dbfe113..b57a7f74ba24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26829,6 +26829,7 @@ with pkgs;
 
   inherit (mopidyPackages)
     mopidy
+    mopidy-bandcamp
     mopidy-iris
     mopidy-local
     mopidy-moped
