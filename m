From: "Dacio Romero" <dacioromero@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] update gnome-feeds to 2.2.0, syndom to unstable-2023-03-25
Date: Sun, 19 Feb 2023 01:54:47 +0000
Message-ID: <217060.patch.a28ed9bb2511@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060/commits/a28ed9bb2511e1e91a2549b3efc221bf2ee3afaa
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/feedreaders/gnome-feeds/default.nix        | 8 ++++----
 pkgs/development/python-modules/syndom/default.nix        | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
index 2b0282571653..90b29cece09d 100644
--- a/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
+++ b/pkgs/applications/networking/feedreaders/gnome-feeds/default.nix
@@ -14,20 +14,20 @@
 , glib-networking
 , gtk4
 , libadwaita
-, webkitgtk_5_0
+, webkitgtk_6_0
 , python3
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "gnome-feeds";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "gfeeds";
     rev = version;
-    sha256 = "sha256-bdDEAv4R4RRpuUgpLS2codl3tUeHK1gEzLbSgHdGKfg=";
+    sha256 = "sha256-XKwRFjz4ocH01mj8KshLGmGxbm/uvDiyYRf65KL0UFw=";
   };
 
   format = "other";
@@ -48,7 +48,7 @@ python3.pkgs.buildPythonApplication rec {
     glib-networking
     gtk4
     libadwaita
-    webkitgtk_5_0
+    webkitgtk_6_0
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
index 66a3fa233c0d..9aa93b6cd978 100644
--- a/pkgs/development/python-modules/syndom/default.nix
+++ b/pkgs/development/python-modules/syndom/default.nix
@@ -13,15 +13,15 @@
 
 buildPythonPackage rec {
   pname = "syndom";
-  version = "1.0";
+  version = "unstable-2023-03-25";
 
   format = "other";
 
   src = fetchFromGitLab {
     owner = "gabmus";
     repo = "syndication-domination";
-    rev = version;
-    sha256 = "sha256-IABeXK8fUMSFG8y5c3lZS68TO+Ui3CaOoXJ6HKWaOJ0=";
+    rev = "75920321062d682437f3fb0319dad227d8b18f6c";
+    sha256 = "sha256-fOlE9CsNcmGkVBXaqYHxLDWB8voeRp46+dZYIJIwg7o=";
   };
 
   # Python 2.x is not supported.
