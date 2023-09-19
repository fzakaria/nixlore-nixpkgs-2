From: "wingdeans" <66850754+wingdeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] web-ext: build with NODE_ENV=production
Date: Tue, 19 Sep 2023 20:01:15 +0000
Message-ID: <256175.patch.f4a6b7a48429@nixpkgs.nixlore.dev>
In-Reply-To: <256175@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175/commits/f4a6b7a48429f682e6283c7a5314c263fe257b85
X-GitHub-Login: wingdeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/web-ext/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/web-ext/default.nix b/pkgs/development/tools/web-ext/default.nix
index acadcd94b57f..57d34cfa750f 100644
--- a/pkgs/development/tools/web-ext/default.nix
+++ b/pkgs/development/tools/web-ext/default.nix
@@ -16,6 +16,13 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-KPBKUjCxva11w/E+Qhlx+1vikpCL7Hr9MiKenYHEVSU=";
 
+  # web-ext defaults to development builds:
+  #   https://github.com/mozilla/web-ext/blob/master/CONTRIBUTING.md#build-web-ext
+  # Install dependencies with NODE_ENV=dev but build with NODE_ENV=production
+  preBuild = ''
+    export NODE_ENV=production
+  '';
+
   meta = {
     description = "A command line tool to help build, run, and test web extensions";
     homepage = "https://github.com/mozilla/web-ext";
