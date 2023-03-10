From: "mar-jac" <55053226+mar-jac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update default.nix
Date: Fri, 10 Mar 2023 22:06:02 +0000
Message-ID: <220565.patch.0cf9c84942a4@nixpkgs.nixlore.dev>
In-Reply-To: <220565@nixpkgs.nixlore.dev>
References: <220565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220565/commits/0cf9c84942a4fdea0cf7187e586caa56bcb7ad36
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmpreaper/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
index 5431b3ca5495..9969e817b8d9 100644
--- a/pkgs/tools/misc/tmpreaper/default.nix
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -21,14 +21,12 @@ stdenv.mkDerivation rec {
     autoreconf -vfi
   '';
 
-  configureFlags = [ "--prefix=${prefix}" "--sysconfdir=${etc}" ];
-
   doCheck = true;
 
-  meta = {
-    description = "Clean up files in directories based on their age";
-    homepage = homepage;
-    license = license;
-    platforms = [ "x86_64-linux" "aarch64-linux" "darwin" ];
+  meta = with stdenv.lib; {
+    description = "Cleans up files in directories based on their age and/or size.";
+    homepage = https://packages.debian.org/stable/tmpreaper;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.joachifm ];
   };
 }
