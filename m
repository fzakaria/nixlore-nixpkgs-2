From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pantheon.pantheon-agent-geoclue2: drop
Date: Wed, 24 May 2023 09:29:52 +0000
Message-ID: <233779.patch.37ed799ebe77@nixpkgs.nixlore.dev>
In-Reply-To: <233779@nixpkgs.nixlore.dev>
References: <233779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233779/commits/37ed799ebe77430cebee811c7072d2c0e43e8fb0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not maintained.
---
 pkgs/desktops/pantheon/default.nix            |  4 +-
 .../pantheon-agent-geoclue2/default.nix       | 61 -------------------
 2 files changed, 2 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/desktops/pantheon/services/pantheon-agent-geoclue2/default.nix

diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 9ba16c2eb765..284f3932831c 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -135,8 +135,6 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   elementary-settings-daemon = callPackage ./services/elementary-settings-daemon { };
 
-  pantheon-agent-geoclue2 = callPackage ./services/pantheon-agent-geoclue2 { };
-
   pantheon-agent-polkit = callPackage ./services/pantheon-agent-polkit { };
 
   xdg-desktop-portal-pantheon = callPackage ./services/xdg-desktop-portal-pantheon { };
@@ -250,4 +248,6 @@ lib.makeScope pkgs.newScope (self: with self; {
 
   notes-up = throw "The ‘pantheon.notes-up’ alias was removed on 2022-02-02, please use ‘pkgs.notes-up’ directly."; # added 2021-12-18
 
+  pantheon-agent-geoclue2 = throw "pantheon-agent-geoclue2 has been removed, portals are preferred these days."; # added 2023-05-24
+
 }
diff --git a/pkgs/desktops/pantheon/services/pantheon-agent-geoclue2/default.nix b/pkgs/desktops/pantheon/services/pantheon-agent-geoclue2/default.nix
deleted file mode 100644
index 942e53aaf8a4..000000000000
--- a/pkgs/desktops/pantheon/services/pantheon-agent-geoclue2/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix-update-script
-, pkg-config
-, meson
-, ninja
-, vala
-, glib
-, gtk3
-, libgee
-, desktop-file-utils
-, geoclue2
-, granite
-, wrapGAppsHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pantheon-agent-geoclue2";
-  version = "1.0.6";
-
-  src = fetchFromGitHub {
-    owner = "elementary";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-DvE0/bR4mVfqCw/c/1h75M8DfCiNPZ2h6Jl6ySk1qxs=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsHook
-  ];
-
-  buildInputs = [
-    geoclue2
-    granite
-    gtk3
-    libgee
-  ];
-
-  # This should be provided by a post_install.py script - See -> https://github.com/elementary/pantheon-agent-geoclue2/pull/21
-  postInstall = ''
-    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Pantheon Geoclue2 Agent";
-    homepage = "https://github.com/elementary/pantheon-agent-geoclue2";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.pantheon.members;
-  };
-}
