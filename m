From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasmatube: init at unstable-2021-03-18
Date: Sun, 21 Mar 2021 13:17:04 +0000
Message-ID: <117117.patch.0adfc0407d57@nixpkgs.nixlore.dev>
In-Reply-To: <117117@nixpkgs.nixlore.dev>
References: <117117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117117/commits/0adfc0407d57bbae5463bedb8054bbab227aabb9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/plasmatube/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/applications/video/plasmatube/default.nix

diff --git a/pkgs/applications/video/plasmatube/default.nix b/pkgs/applications/video/plasmatube/default.nix
new file mode 100644
index 000000000000..41bcde2de357
--- /dev/null
+++ b/pkgs/applications/video/plasmatube/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, mkDerivation
+, fetchFromGitLab
+, cmake
+, extra-cmake-modules
+, kcoreaddons
+, kdeclarative
+, ki18n
+, kirigami2
+, mpv
+, qtmultimedia
+, qtquickcontrols2
+, youtube-dl
+}:
+
+mkDerivation rec {
+  pname = "plasmatube";
+  version = "unstable-2021-03-18";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "lnj";
+    repo = "plasmatube";
+    rev = "48dd9056326f512c2b67a2d7faecb7c02b1fe253";
+    sha256 = "14p623ra2m5n1r4aly5nlrd7qbb85ycnjf1mzb9mspm8r22nlv4g";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kcoreaddons
+    kdeclarative
+    ki18n
+    kirigami2
+    mpv
+    qtmultimedia
+    qtquickcontrols2
+  ];
+
+  qtWrapperArgs = [
+    "--prefix" "PATH" ":" (lib.makeBinPath [ youtube-dl ])
+  ];
+
+  meta = with lib; {
+    description = "Kirigami YouTube video player based on libmpv and youtube-dl";
+    homepage = "https://invent.kde.org/lnj/plasmatube";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6619457a8b14..23765ad8192a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24837,6 +24837,8 @@ in
 
   piston-cli = callPackage ../tools/misc/piston-cli { };
 
+  plasmatube = libsForQt5.callPackage ../applications/video/plasmatube { };
+
   plater = libsForQt5.callPackage ../applications/misc/plater { };
 
   plexamp = callPackage ../applications/audio/plexamp { };
