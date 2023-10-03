From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Switch from graalvm17-ce to graalvm-ce
Date: Tue, 03 Oct 2023 16:49:42 +0000
Message-ID: <258830.patch.42e401dcc436@nixpkgs.nixlore.dev>
In-Reply-To: <258830@nixpkgs.nixlore.dev>
References: <258830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258830/commits/42e401dcc436e1989d29fdd76fc8dab777a65a66
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httpx-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httpx-cli/package.nix b/pkgs/by-name/ht/httpx-cli/package.nix
index cb9cae407b94..c6f3ae009d4b 100644
--- a/pkgs/by-name/ht/httpx-cli/package.nix
+++ b/pkgs/by-name/ht/httpx-cli/package.nix
@@ -1,7 +1,7 @@
-{ lib, fetchFromGitHub, graalvm17-ce, maven, fetchurl }:
+{ lib, fetchFromGitHub, graalvm-ce, maven, fetchurl }:
 let
   mavenJdk17 = maven.override {
-    jdk = graalvm17-ce;
+    jdk = graalvm-ce;
   };
   metadataVersion = "0.3.4";
 in
@@ -43,6 +43,6 @@ mavenJdk17.buildMavenPackage rec {
     license = licenses.apsl20;
     mainProgram = "httpx-cli";
     maintainers = with maintainers; [ ghostbuster91 ];
-    inherit (graalvm17-ce.meta) platforms;
+    inherit (graalvm-ce.meta) platforms;
   };
 }
