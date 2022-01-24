From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] mpc_cli: install shell completions
Date: Mon, 24 Jan 2022 18:11:02 +0000
Message-ID: <156571.patch.54d5c634d04f@nixpkgs.nixlore.dev>
In-Reply-To: <156571@nixpkgs.nixlore.dev>
References: <156571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156571/commits/54d5c634d04f9c17b093b9bdea48f78bbe458f33
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mpc/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/mpc/default.nix b/pkgs/applications/audio/mpc/default.nix
index 38f417ea2bcd..8fdd05776c97 100644
--- a/pkgs/applications/audio/mpc/default.nix
+++ b/pkgs/applications/audio/mpc/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, installShellFiles
 , libiconv
 , libmpdclient
 , meson
@@ -15,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "MusicPlayerDaemon";
-    repo = "mpc";
+    repo = pname;
     rev = "v${version}";
     hash = "sha256-2FjYBfak0IjibuU+CNQ0y9Ei8hTZhynS/BK2DNerhVw=";
   };
@@ -26,16 +27,26 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   nativeBuildInputs = [
+    installShellFiles
     meson
     ninja
     pkg-config
     sphinx
   ];
 
+  postInstall = ''
+    installShellCompletion --cmd mpc --bash $out/share/doc/mpc/contrib/mpc-completion.bash
+  '';
+
+  postFixup = ''
+    rm $out/share/doc/mpc/contrib/mpc-completion.bash
+  '';
+
   meta = with lib; {
     homepage = "https://www.musicpd.org/clients/mpc/";
     description = "A minimalist command line interface to MPD";
-    license = licenses.gpl2;
+    changelog = "https://raw.githubusercontent.com/MusicPlayerDaemon/mpc/v${version}/NEWS";
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = with platforms; unix;
   };
