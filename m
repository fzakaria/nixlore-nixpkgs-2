From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghz: add version tests
Date: Sat, 01 Jul 2023 22:50:35 +0000
Message-ID: <240983.patch.d3812c830701@nixpkgs.nixlore.dev>
In-Reply-To: <240983@nixpkgs.nixlore.dev>
References: <240983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240983/commits/d3812c83070176a5503b8e75c7b0c3ade1a01038
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/ghz/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
index d1b2c1b6407e..89253f3fe489 100644
--- a/pkgs/tools/networking/ghz/default.nix
+++ b/pkgs/tools/networking/ghz/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, testers, ghz }:
 
 buildGoModule rec {
   pname = "ghz";
@@ -21,6 +21,16 @@ buildGoModule rec {
     "-X=main.version=${version}"
   ];
 
+  passthru.tests = {
+    version = testers.testVersion {
+      package = ghz;
+    };
+    web-version = testers.testVersion {
+      package = ghz;
+      command = "ghz-web -v";
+    };
+  };
+
   meta = with lib; {
     description = "Simple gRPC benchmarking and load testing tool";
     homepage = "https://ghz.sh";
