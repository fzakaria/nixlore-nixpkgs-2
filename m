From: "Cale Black" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dwmblocks-async: init at 2773129
Date: Fri, 30 Jun 2023 02:39:04 +0000
Message-ID: <240634.patch.0cf61b83d6f5@nixpkgs.nixlore.dev>
In-Reply-To: <240634@nixpkgs.nixlore.dev>
References: <240634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240634/commits/0cf61b83d6f5e6b597f57788d5eb1a8d485a3890
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../misc/dwmblocks-async/default.nix          | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/misc/dwmblocks-async/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dfedfde86884..ece54c137ebf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13079,6 +13079,12 @@
     githubId = 4201956;
     name = "pongo1231";
   };
+  poptart = {
+    email = "poptart@hosakacorp.net";
+    github = "terrorbyte";
+    githubId = 1601039;
+    name = "Cale Black";
+  };
   portothree = {
     name = "Gustavo Porto";
     email = "gus@p8s.co";
diff --git a/pkgs/applications/misc/dwmblocks-async/default.nix b/pkgs/applications/misc/dwmblocks-async/default.nix
new file mode 100644
index 000000000000..661f187d2c99
--- /dev/null
+++ b/pkgs/applications/misc/dwmblocks-async/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, libX11, patches ? [ ] }:
+
+stdenv.mkDerivation {
+  pname = "dwmblocks-async";
+  version = "unstable-2023-04-05";
+
+  src = fetchFromGitHub {
+    owner = "UtkarshVerma";
+    repo = "dwmblocks-async";
+    rev = "27731295335d31966491f55f54912c3b9dd1a7a7";
+    sha256 = "sha256-9VHalp9NM26yQ3A9NgbPFiukxfaKnv/VcKJpQh1lhu4=";
+  };
+
+  inherit patches;
+
+  buildInputs = [ libX11 ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    description =
+      "A dwm status bar that utilizes a modular and async design to keep it responsive";
+    homepage = "https://github.com/UtkarshVerma/dwmblocks-async";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ poptart ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b940d883ff73..ff38ea18082e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30521,6 +30521,8 @@ with pkgs;
 
   dwmblocks = callPackage ../applications/misc/dwmblocks { };
 
+  dwmblocks-async = callPackage ../applications/misc/dwmblocks-async { };
+
   dwmbar = callPackage ../applications/misc/dwmbar { };
 
   dwm-status = callPackage ../applications/window-managers/dwm/dwm-status.nix { };
