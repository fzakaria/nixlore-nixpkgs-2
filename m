From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keycloak.scim-for-keycloak: kc-15-b2 -> kc-20-b1
Date: Tue, 29 Aug 2023 11:57:01 +0000
Message-ID: <252130.patch.55209e512b02@nixpkgs.nixlore.dev>
In-Reply-To: <252130@nixpkgs.nixlore.dev>
References: <252130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252130/commits/55209e512b0205fa360c2f46354561c37d57e155
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/keycloak/scim-for-keycloak/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/keycloak/scim-for-keycloak/default.nix b/pkgs/servers/keycloak/scim-for-keycloak/default.nix
index e192f38fcb109..81686d2be1d95 100644
--- a/pkgs/servers/keycloak/scim-for-keycloak/default.nix
+++ b/pkgs/servers/keycloak/scim-for-keycloak/default.nix
@@ -5,20 +5,19 @@
 
 maven.buildMavenPackage rec {
   pname = "scim-for-keycloak";
-  version = "kc-15-b2"; # When updating also update mvnHash
+  version = "kc-20-b1"; # When updating also update mvnHash
 
   src = fetchFromGitHub {
     owner = "Captain-P-Goldfish";
     repo = "scim-for-keycloak";
     rev = version;
-    sha256 = "K34c7xISjEETI3jFkRLdZ0C8pZHTWtPtrrIzwC76Tv0=";
+    hash = "sha256-kHjCVkcD8C0tIaMExDlyQmcWMhypisR1nyG93laB8WU=";
   };
 
-  mvnHash = "sha256-MWxm2q6tx8YcdEsleC2h+s+lp9whi11VQ1yFr8AZUyQ=";
+  mvnHash = "sha256-cOuJSU57OuP+U7lI+pDD7g9HPIfZAoDPYLf+eO+XuF4=";
 
   installPhase = ''
-    EAR=$(find -iname "*.ear")
-    install -D "$EAR" "$out/$(basename $EAR)"
+    install -D "scim-for-keycloak-server/target/scim-for-keycloak-${version}.jar" "$out/scim-for-keycloak-${version}.jar"
   '';
 
   meta = with lib; {
