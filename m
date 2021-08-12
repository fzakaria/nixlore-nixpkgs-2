From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] pkgs/houdini: add version to store path
Date: Thu, 12 Aug 2021 06:40:20 +0000
Message-ID: <133591.patch.fe10ad548686@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591/commits/fe10ad5486866a43895c1a4b90521a6da8b2b7f8
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Untested because it's fetch restricted, but included for consistency
with other packages that I'm making a similar refactor for.
---
 pkgs/applications/misc/houdini/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/houdini/default.nix b/pkgs/applications/misc/houdini/default.nix
index db06efd6a2a2..adbf41312b11 100644
--- a/pkgs/applications/misc/houdini/default.nix
+++ b/pkgs/applications/misc/houdini/default.nix
@@ -3,7 +3,7 @@
 let
   houdini-runtime = callPackage ./runtime.nix { };
 in buildFHSUserEnv {
-  name = "houdini-${houdini-runtime.version}";
+  name = houdini-runtime.name;
 
   extraBuildCommands = ''
     mkdir -p $out/usr/lib/sesi
@@ -15,4 +15,3 @@ in buildFHSUserEnv {
 
   runScript = "${undaemonize}/bin/undaemonize ${houdini-runtime}/bin/houdini";
 }
-
