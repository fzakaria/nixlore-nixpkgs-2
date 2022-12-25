From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnome-online-accounts: enable debug info
Date: Sun, 25 Dec 2022 19:14:56 +0000
Message-ID: <207715.patch.0f39f3b19456@nixpkgs.nixlore.dev>
In-Reply-To: <207715@nixpkgs.nixlore.dev>
References: <207715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207715/commits/0f39f3b19456295cd062d2b9f01694cce4662027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is somewhat crash prone.
---
 pkgs/development/libraries/gnome-online-accounts/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gnome-online-accounts/default.nix b/pkgs/development/libraries/gnome-online-accounts/default.nix
index 5344534aec5d..43eb7a2ff301 100644
--- a/pkgs/development/libraries/gnome-online-accounts/default.nix
+++ b/pkgs/development/libraries/gnome-online-accounts/default.nix
@@ -87,6 +87,8 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
 
+  separateDebugInfo = true;
+
   passthru = {
     updateScript = gnome.updateScript {
       versionPolicy = "odd-unstable";
