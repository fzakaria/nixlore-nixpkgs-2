From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-theme: install AUTORS again
Date: Tue, 18 May 2021 15:37:27 +0000
Message-ID: <123533.patch.ea78a9a3ad62@nixpkgs.nixlore.dev>
In-Reply-To: <123533@nixpkgs.nixlore.dev>
References: <123533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123533/commits/ea78a9a3ad62afc53b93de325163de90ce418144
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the AUTHORS and other documentation files
were installed into doc/, this was removed during the upgrade.
---
 pkgs/data/themes/arc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
index 630d928e6027..e9bbf3413c30 100644
--- a/pkgs/data/themes/arc/default.nix
+++ b/pkgs/data/themes/arc/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "jnsh";
     repo = pname;
     rev = version;
-    sha256 = "sha256-BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";
+    sha256 = "BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";
   };
 
   nativeBuildInputs = [
@@ -55,6 +55,10 @@ stdenv.mkDerivation rec {
     "-Dgnome_shell_gresource=true"
   ];
 
+  postInstall = ''
+    install -Dm644 -t $out/share/doc/${pname} $src/AUTHORS $src/*.md
+  '';
+
   meta = with lib; {
     description = "Flat theme with transparent elements for GTK 3, GTK 2 and Gnome Shell";
     homepage = "https://github.com/jnsh/arc-theme";
