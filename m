From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] add-opengl-runpath: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:39 +0000
Message-ID: <146601.patch.3a0a2d8c6b0e@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/3a0a2d8c6b0e82672f067f3e311af942102b0cd1
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/ad/addDriverRunpath/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh b/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh
index 86a41a7e2519..bcb6023387e8 100644
--- a/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh
+++ b/pkgs/by-name/ad/addDriverRunpath/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found.
 # This is needed to not rely on LD_LIBRARY_PATH which does not work with setuid
 # executables. Fixes https://github.com/NixOS/nixpkgs/issues/22760. It must be run
@@ -26,4 +27,3 @@ addDriverRunpath() {
         patchelf --set-rpath "@driverLink@/lib:$origRpath" ${forceRpath:+--force-rpath} "$file"
     done
 }
-
