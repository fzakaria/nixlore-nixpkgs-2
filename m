From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gamehub: added meta attribute
Date: Wed, 07 Oct 2020 14:03:53 +0000
Message-ID: <99957.patch.405ce011dabc@nixpkgs.nixlore.dev>
In-Reply-To: <99957@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957/commits/405ce011dabca69f90184627d4f854745961e291
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamehub/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
index 6a2cebc7bc83..1f4d7211009d 100644
--- a/pkgs/games/gamehub/default.nix
+++ b/pkgs/games/gamehub/default.nix
@@ -20,4 +20,11 @@ stdenv.mkDerivation rec {
     glib gtk3 libgee libsoup
     json-glib sqlite webkitgtk libmanette libXtst
   ];
+  meta = with stdenv.lib;{
+    description = "All your games in one place";
+    homepage = "https://tkashkin.tk/projects/gamehub/";
+    mantainers = with mantainers;[ pasqui23 ];
+    license = with licenses;[ gpl3Only ];
+    platforms = with platforms;[ linux ];
+  };
 }
