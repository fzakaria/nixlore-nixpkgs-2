From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync: AirPlay 2 build needs xxd as native input
Date: Sat, 07 Oct 2023 21:30:19 +0000
Message-ID: <259635.patch.13a2ae635db9@nixpkgs.nixlore.dev>
In-Reply-To: <259635@nixpkgs.nixlore.dev>
References: <259635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259635/commits/13a2ae635db99ef1e35e7f317346a457e73eb98b
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/shairport-sync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index a43af617bbb9..f5f70ae83390 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -58,7 +58,8 @@ stdenv.mkDerivation rec {
     # To achieve this, we coerce the output to a string to prevent
     # mkDerivation's splicing logic from kicking in.
     "${glib.dev}"
-  ];
+  ]
+  ++ optional enableAirplay2 unixtools.xxd;
 
   makeFlags = [
     # Workaround for https://github.com/mikebrady/shairport-sync/issues/1705
@@ -83,7 +84,6 @@ stdenv.mkDerivation rec {
     libgcrypt
     libuuid
     ffmpeg
-    unixtools.xxd
   ]
   ++ optional stdenv.isLinux glib;
 
