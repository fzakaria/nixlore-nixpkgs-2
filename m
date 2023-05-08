From: "Joe Dupuis" <joe@dupuis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CGIF: init at 0.3.1
Date: Mon, 08 May 2023 04:22:54 +0000
Message-ID: <230610.patch.31615c367873@nixpkgs.nixlore.dev>
In-Reply-To: <230610@nixpkgs.nixlore.dev>
References: <230610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230610/commits/31615c3678730d86f15f4ce07be1a28a2865813a
X-GitHub-Login: JoeDupuis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for GIF saving support to libvips.
---
 maintainers/maintainer-list.nix             |  5 +++
 pkgs/development/libraries/cgif/default.nix | 36 +++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/cgif/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 780c1dbd9c48..480150102cc5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8188,6 +8188,11 @@
     githubId = 55951;
     name = "Joe DeVivo";
   };
+  joedupuis = {
+    github = "JoeDupuis";
+    githubId = 1518299;
+    name = "Joé Dupuis";
+  };
   joelancaster = {
     email = "joe.a.lancas@gmail.com";
     github = "JoeLancaster";
diff --git a/pkgs/development/libraries/cgif/default.nix b/pkgs/development/libraries/cgif/default.nix
new file mode 100644
index 000000000000..e851d8df9a47
--- /dev/null
+++ b/pkgs/development/libraries/cgif/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, meson
+, ninja
+}:
+stdenv.mkDerivation rec {
+  pname = "cgif";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "dloebl";
+    repo = "cgif";
+    rev = "V${version}";
+    sha256 = "sha256-G7WWWdpZIb3A6Xt2HNZfAdg+uBKdOYJoy3FdBio98OY=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/dloebl/cgif";
+    description = "GIF encoder written in C";
+    license = licenses.mit;
+    maintainers = with maintainers; [ joedupuis ];
+    platforms = platforms.unix;
+  };
+}
