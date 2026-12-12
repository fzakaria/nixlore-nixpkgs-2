From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jstest-gtk: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:00:45 +0000
Message-ID: <601578.patch.17932df27a87@nixpkgs.nixlore.dev>
In-Reply-To: <601578@nixpkgs.nixlore.dev>
References: <601578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601578/commits/17932df27a87375dc21629b1d9a0a54f85a7c7aa
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jstest-gtk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/js/jstest-gtk/package.nix b/pkgs/by-name/js/jstest-gtk/package.nix
index b5ceca969b97..3e5f4dd13bd5 100644
--- a/pkgs/by-name/js/jstest-gtk/package.nix
+++ b/pkgs/by-name/js/jstest-gtk/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   pkg-config,
   gtkmm3,
@@ -20,11 +21,15 @@ stdenv.mkDerivation {
     sha256 = "sha256-ypGMxN0k+Y72Hjk5OKJMdc4mci38xg3DJYkboOpa/fs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of the jstest-gtk launcher script
     gtkmm3
     libsigcxx_2_0
     libx11
