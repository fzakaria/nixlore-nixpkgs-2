From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] yarn: install bash completions
Date: Fri, 27 Jan 2023 12:28:42 +0000
Message-ID: <212948.patch.0e6e5de21e2e@nixpkgs.nixlore.dev>
In-Reply-To: <212948@nixpkgs.nixlore.dev>
References: <212948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212948/commits/0e6e5de21e2ee9f47b53cd5e4c492e74a2300d28
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index b3bc6bc62b95..9bd4c3c3a24a 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -1,5 +1,13 @@
-{ lib, stdenv, nodejs, fetchzip, testers, yarn }:
+{ lib, stdenv, nodejs, fetchFromGitHub, fetchzip, testers, yarn }:
 
+let
+  completion = fetchFromGitHub {
+    owner = "dsifford";
+    repo = "yarn-completion";
+    rev = "v0.17.0";
+    hash = "sha256-z7KPXeYPPRuaEPxgY6YqsLt9n8cSsW3n2FhOzVde1HU=";
+  };
+in
 stdenv.mkDerivation rec {
   pname = "yarn";
   version = "1.22.19";
@@ -12,10 +20,11 @@ stdenv.mkDerivation rec {
   buildInputs = [ nodejs ];
 
   installPhase = ''
-    mkdir -p $out/{bin,libexec/yarn/}
+    mkdir -p $out/{bin,libexec/yarn/,share/bash-completion/completions/}
     cp -R . $out/libexec/yarn
     ln -s $out/libexec/yarn/bin/yarn.js $out/bin/yarn
     ln -s $out/libexec/yarn/bin/yarn.js $out/bin/yarnpkg
+    ln -s ${completion}/yarn-completion.bash $out/share/bash-completion/completions/yarn.bash
   '';
 
   passthru.tests = testers.testVersion { package = yarn; };
