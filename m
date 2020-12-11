From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] anki-bin: force x11
Date: Fri, 11 Dec 2020 08:10:37 +0000
Message-ID: <106638.patch.847b317a95f1@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638/commits/847b317a95f13572146fbdc43067a5abd8dcc3a6
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vika <vika@fireburn.ru>
---
 pkgs/games/anki/bin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
index 043a9e040dba..1a642c90d2ec 100644
--- a/pkgs/games/anki/bin.nix
+++ b/pkgs/games/anki/bin.nix
@@ -38,6 +38,8 @@ if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
   name = "anki";
 
   runScript = writeShellScript "anki-wrapper.sh" ''
+    # Wayland support is broken, disable via ENV variable
+    export QT_QPA_PLATFORM=xcb
     exec ${unpacked}/bin/anki
   '';
 
