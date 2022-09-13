From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-support/writeTextFile: pass doCheck and checkInputs
Date: Tue, 13 Sep 2022 17:02:35 +0000
Message-ID: <191090.patch.f5b69b0b8b47@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090/commits/f5b69b0b8b47fb2a2e7f2eaee52aa221d3d544d0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to easily write functions which use writeTextFile to
validate or sanitize input text
---
 pkgs/build-support/trivial-builders.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index e73cb9c5decb..69c498997907 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -111,10 +111,12 @@ rec {
     , executable ? false # run chmod +x ?
     , destination ? ""   # relative path appended to $out eg "/bin/foo"
     , checkPhase ? ""    # syntax checks, e.g. for scripts
+    , doCheck ? checkPhase != ""
+    , checkInputs ? []
     , meta ? { }
     }:
     runCommand name
-      { inherit text executable checkPhase meta;
+      { inherit text executable checkPhase checkInputs doCheck meta;
         passAsFile = [ "text" ];
         # Pointless to do this on a remote machine.
         preferLocalBuild = true;
