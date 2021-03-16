From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] kgx: gnome3.libgtop -> libgtop
Date: Tue, 16 Mar 2021 23:28:33 +0000
Message-ID: <116564.patch.c3e3a8b21bc7@nixpkgs.nixlore.dev>
In-Reply-To: <116564@nixpkgs.nixlore.dev>
References: <116564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116564/commits/c3e3a8b21bc7c7f248d64274fd876fd972741c04
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix building with `config.allowAliases = false;`.
---
 pkgs/applications/terminal-emulators/kgx/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/terminal-emulators/kgx/default.nix b/pkgs/applications/terminal-emulators/kgx/default.nix
index 9f8b3444ffb4..4e8cf06c1fdb 100644
--- a/pkgs/applications/terminal-emulators/kgx/default.nix
+++ b/pkgs/applications/terminal-emulators/kgx/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitLab
 , gettext
 , gnome3
+, libgtop
 , gtk3
 , libhandy
 , pcre2
@@ -33,7 +34,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     gettext
-    gnome3.libgtop
+    libgtop
     gnome3.nautilus
     gtk3
     libhandy
