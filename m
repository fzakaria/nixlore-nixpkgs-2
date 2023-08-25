From: "Sridhar Ratnakumar" <3998+srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivial-builders: add meta to writeShellApplication
Date: Fri, 25 Aug 2023 13:40:12 +0000
Message-ID: <251369.patch.250d32477655@nixpkgs.nixlore.dev>
In-Reply-To: <251369@nixpkgs.nixlore.dev>
References: <251369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251369/commits/250d32477655f7fb70eaaf41e1d5de77bc9b2b5b
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 7c4d204df4074..b82d461b593d9 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -336,10 +336,11 @@ rec {
     { name
     , text
     , runtimeInputs ? [ ]
+    , meta ? { }
     , checkPhase ? null
     }:
     writeTextFile {
-      inherit name;
+      inherit name meta;
       executable = true;
       destination = "/bin/${name}";
       allowSubstitutes = true;
