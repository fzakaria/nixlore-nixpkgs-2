From: "Benjamin Andresen" <b@lambda.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: move exec.jar to libexec
Date: Mon, 16 Nov 2020 18:45:37 +0000
Message-ID: <103982.patch.b152cc471050@nixpkgs.nixlore.dev>
In-Reply-To: <103982@nixpkgs.nixlore.dev>
References: <103982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103982/commits/b152cc471050a08b537630e6343d325512535a6c
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes #103972
---
 pkgs/development/interpreters/clojure/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
index bebb5376b8a2..da9ebcfead14 100644
--- a/pkgs/development/interpreters/clojure/default.nix
+++ b/pkgs/development/interpreters/clojure/default.nix
@@ -21,9 +21,9 @@ stdenv.mkDerivation rec {
     ''
       mkdir -p $out/libexec
       cp clojure-tools-${version}.jar $out/libexec
+      cp exec.jar $out/libexec
       cp example-deps.edn $out
       cp deps.edn $out
-      cp exec.jar $out
 
       substituteInPlace clojure --replace PREFIX $out
 
