From: "florian on nixos (Florian Brandes)" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-jellyfin: init at 1.0.2
Date: Tue, 21 Dec 2021 11:14:15 +0000
Message-ID: <151546.patch.0bd60ff5a0d8@nixpkgs.nixlore.dev>
In-Reply-To: <151546@nixpkgs.nixlore.dev>
References: <151546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151546/commits/0bd60ff5a0d8c6919a0ecc0d7206f9d39312ac30
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds a jellyfin module for mopidy music server
---
 maintainers/maintainer-list.nix             | 10 +++++++++
 pkgs/applications/audio/mopidy/default.nix  |  2 ++
 pkgs/applications/audio/mopidy/jellyfin.nix | 25 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 4 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy/jellyfin.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fb9ad4fe3af4..a54050e8d2f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4173,6 +4173,16 @@
     github = "Gabriel439";
     githubId = 1313787;
     name = "Gabriel Gonzalez";
+  };
+   gador = {
+    email = "florian.brandes@posteo.de";
+    github = "gador";
+    githubId = 1883533;
+    name = "Florian Brandes";
+    keys = [{
+      longkeyid = "rsa4096/0xBBB3E40E53797FD9";
+      fingerprint = "0200 3EF8 8D2B CF2D 8F00  FFDC BBB3 E40E 5379 7FD9";
+    }];
   };
   gal_bolle = {
     email = "florent.becker@ens-lyon.org";
diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
index 971b226bc81d..d1b43bc4489b 100644
--- a/pkgs/applications/audio/mopidy/default.nix
+++ b/pkgs/applications/audio/mopidy/default.nix
@@ -9,6 +9,8 @@ lib.makeScope newScope (self: with self; {
 
   mopidy-iris = callPackage ./iris.nix { };
 
+  mopidy-jellyfin = callPackage ./jellyfin.nix { };
+
   mopidy-local = callPackage ./local.nix { };
 
   mopidy-moped = callPackage ./moped.nix { };
diff --git a/pkgs/applications/audio/mopidy/jellyfin.nix b/pkgs/applications/audio/mopidy/jellyfin.nix
new file mode 100644
index 000000000000..617f3d6b801d
--- /dev/null
+++ b/pkgs/applications/audio/mopidy/jellyfin.nix
@@ -0,0 +1,25 @@
+{ lib, fetchFromGitHub, python3Packages, mopidy }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "mopidy-jellyfin";
+  version = "v1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "jellyfin";
+    repo = pname;
+    rev = version;
+    sha256 = "1ixx3pxf5krhj7jpg0nhxmxvpxzwj79i63a4d58zkpr7baj60iy0";
+  };
+
+  propagatedBuildInputs = [ mopidy python3Packages.websocket-client python3Packages.unidecode ];
+
+  # mopidy-jellyfin can't be imported
+  # pythonImportsCheck = [ "mopidy-jellyfin" ];
+
+  meta = with lib; {
+    homepage = "https://mopidy.com/ext/jellyfin/";
+    description = "Mopidy extension for playing music from a Jellyfin Music Server";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ maintainers.gador ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 706f0f1cbc91..ac0b163bdc40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27065,6 +27065,7 @@ with pkgs;
   inherit (mopidyPackages)
     mopidy
     mopidy-iris
+    mopidy-jellyfin
     mopidy-local
     mopidy-moped
     mopidy-mopify
