From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dbqn-native: reduce closure size
Date: Tue, 05 Oct 2021 10:53:00 +0000
Message-ID: <140601.patch.860e3e619fa3@nixpkgs.nixlore.dev>
In-Reply-To: <140601@nixpkgs.nixlore.dev>
References: <140601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140601/commits/860e3e619fa3f13985e1653ad3f27fbb02c92b42
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #140287 we can use graalvm11-ce's lib output for the C libraries
to link against. This output is much smaller than graalvm11-ce.out since
it's just a bunch of symlinks. This saves downloading 1GB of GraalVM when
substituting dbqn-native.
---
 pkgs/development/interpreters/bqn/dzaima-bqn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix b/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
index 4deaeb51afa7..c99a49c82f9b 100644
--- a/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
+++ b/pkgs/development/interpreters/bqn/dzaima-bqn/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     ./build8
   '' + lib.optionalString buildNativeImage ''
     native-image --report-unsupported-elements-at-runtime \
+      -H:CLibraryPath=${lib.getLib jdk}/lib \
       -J-Dfile.encoding=UTF-8 -jar BQN.jar dbqn
   '' + ''
     runHook postBuild
