From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] babashka: default to CLJ_TOOLS version provided by Clojure
Date: Sun, 03 Sep 2023 11:37:22 +0000
Message-ID: <253100.patch.5869b5d68bf4@nixpkgs.nixlore.dev>
In-Reply-To: <253100@nixpkgs.nixlore.dev>
References: <253100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253100/commits/5869b5d68bf45839e77e94bdab2f8aa1d24f73e1
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/babashka/wrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
index 64c4acff066c5..d8daef2389d45 100644
--- a/pkgs/development/interpreters/babashka/wrapped.nix
+++ b/pkgs/development/interpreters/babashka/wrapped.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
       makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
         --inherit-argv0 \
         --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
+        --set-default DEPS_CLJ_TOOLS_VERSION ${clojure.version} \
         --set-default JAVA_HOME ${jdkBabashka}
 
       substituteInPlace $out/bin/bb \
