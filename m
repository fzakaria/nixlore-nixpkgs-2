From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <viraptor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ssh-import-id: add man page
Date: Mon, 02 May 2022 11:04:23 +0000
Message-ID: <171237.patch.19e3c148be8d@nixpkgs.nixlore.dev>
In-Reply-To: <171237@nixpkgs.nixlore.dev>
References: <171237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171237/commits/19e3c148be8d0a6ccb5d649bf25b335c371d505e
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ssh-import-id/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/admin/ssh-import-id/default.nix b/pkgs/tools/admin/ssh-import-id/default.nix
index 031bb316ca55..2e457c6df9b3 100644
--- a/pkgs/tools/admin/ssh-import-id/default.nix
+++ b/pkgs/tools/admin/ssh-import-id/default.nix
@@ -4,6 +4,7 @@
 , requests
 , distro
 , makeWrapper
+, installShellFiles
 , extraHandlers ? []
 }:
 
@@ -24,8 +25,13 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     makeWrapper
+    installShellFiles
   ];
 
+  postInstall = ''
+    installManPage $src/usr/share/man/man1/ssh-import-id.1
+  '';
+
   # handlers require main bin, main bin requires handlers
   makeWrapperArgs = [ "--prefix" ":" "$out/bin" ];
 
