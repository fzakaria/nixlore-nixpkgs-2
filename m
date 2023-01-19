From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stacktile: init at 1.0.0
Date: Thu, 19 Jan 2023 20:56:05 +0000
Message-ID: <211650.patch.a56e7d85815d@nixpkgs.nixlore.dev>
In-Reply-To: <211650@nixpkgs.nixlore.dev>
References: <211650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211650/commits/a56e7d85815d7796e957f6b66333163bd4b2f551
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stacktile/default.nix | 37 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/stacktile/default.nix

diff --git a/pkgs/applications/misc/stacktile/default.nix b/pkgs/applications/misc/stacktile/default.nix
new file mode 100644
index 000000000000..5b8568dcb1f0
--- /dev/null
+++ b/pkgs/applications/misc/stacktile/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromSourcehut
+, wayland
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stacktile";
+  version = "1.0.0";
+
+  src = fetchFromSourcehut {
+    owner = "~leon_plickat";
+    repo = pname;
+    fetchSubmodules = true;
+    rev = "v${version}";
+    sha256 = "sha256-IOFxgYMjh92jx2CPfBRZDL/1ucgfHtUyAL5rS2EG+Gc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wayland
+  ];
+
+  makeFlags = [
+    "DESTDIR=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://sr.ht/~leon_plickat/stacktile";
+    description = "A layout generator for river Wayland compositor";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ edrex ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 726b51f14baf..27786f8b9ef7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5411,6 +5411,8 @@ with pkgs;
 
   ssmsh = callPackage ../tools/admin/ssmsh { };
 
+  stacktile = callPackage ../applications/misc/stacktile { };
+
   stacs = callPackage ../tools/security/stacs { };
 
   stagit = callPackage ../development/tools/stagit { };
