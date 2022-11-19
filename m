From: "Joshua Gilman" <joshuagilman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Sat, 19 Nov 2022 02:38:45 +0000
Message-ID: <201844.patch.f5422c786dce@nixpkgs.nixlore.dev>
In-Reply-To: <201844@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844/commits/f5422c786dce30268aba7477a36638d7d8da2827
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index 39c5787e3823..ecf3e42cd419 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -78,7 +78,12 @@ rec {
     }: buildCommand:
     stdenv.mkDerivation ({
       enableParallelBuilding = true;
-      inherit buildCommand name;
+      inherit name;
+      buildCommand = ''
+        runHook preBuild
+        ${buildCommand}
+        runHook postBuild
+      '';
       passAsFile = [ "buildCommand" ]
         ++ (derivationArgs.passAsFile or []);
     }
