From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amberol: add updateScript
Date: Tue, 13 Sep 2022 10:31:26 +0000
Message-ID: <191055.patch.39f19804e936@nixpkgs.nixlore.dev>
In-Reply-To: <191055@nixpkgs.nixlore.dev>
References: <191055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191055/commits/39f19804e9366dd07d8ddf0b283528fecba6e5ed
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/amberol/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/audio/amberol/default.nix b/pkgs/applications/audio/amberol/default.nix
index 5c905f97c4a8..6474839a08f7 100644
--- a/pkgs/applications/audio/amberol/default.nix
+++ b/pkgs/applications/audio/amberol/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, nix-update-script
 , rustPlatform
 , desktop-file-utils
 , appstream-glib
@@ -67,6 +68,12 @@ stdenv.mkDerivation rec {
     dbus
   ];
 
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = pname;
+    };
+  };
+
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/amberol";
     description = "A small and simple sound and music player";
