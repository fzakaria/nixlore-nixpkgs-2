From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] openjdk: setup hook: add nullglob
Date: Mon, 25 Oct 2021 13:45:04 +0000
Message-ID: <142860.patch.ed328874971f@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/ed328874971f06f3dbc5e95e45d0db0d5659ae33
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/set-java-classpath.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/set-java-classpath.sh b/pkgs/build-support/setup-hooks/set-java-classpath.sh
index 445fa56d61de..26f1aae47dab 100644
--- a/pkgs/build-support/setup-hooks/set-java-classpath.sh
+++ b/pkgs/build-support/setup-hooks/set-java-classpath.sh
@@ -5,9 +5,13 @@ export CLASSPATH
 
 addPkgToClassPath () {
     local jar
+    shopt -u failglob
+    shopt -s nullglob
     for jar in $1/share/java/*.jar; do
         export CLASSPATH=''${CLASSPATH-}''${CLASSPATH:+:}''${jar}
     done
+    shopt -u nullglob
+    shopt -s failglob
 }
 
 addEnvHooks "$targetOffset" addPkgToClassPath
