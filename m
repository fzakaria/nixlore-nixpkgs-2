From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mlterm: enableParallelBuilding
Date: Sun, 09 Apr 2023 17:11:21 +0000
Message-ID: <225462.patch.6a3ccf541a9f@nixpkgs.nixlore.dev>
In-Reply-To: <225462@nixpkgs.nixlore.dev>
References: <225462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225462/commits/6a3ccf541a9fc0115948e8aa36e25aa3bde4036b
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/terminal-emulators/mlterm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
index 056ce58e9933..2ac6f45a598d 100644
--- a/pkgs/applications/terminal-emulators/mlterm/default.nix
+++ b/pkgs/applications/terminal-emulators/mlterm/default.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation rec {
     "--with-gui=quartz"
   ] ++ lib.optionals (libssh2 == null) [ " --disable-ssh2" ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     install -D contrib/icon/mlterm-icon.svg "$out/share/icons/hicolor/scalable/apps/mlterm.svg"
     install -D contrib/icon/mlterm-icon-gnome2.png "$out/share/icons/hicolor/48x48/apps/mlterm.png"
