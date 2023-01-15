From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: add {pre,post}Install hooks
Date: Sun, 15 Jan 2023 11:03:11 +0000
Message-ID: <210880.patch.7e09121c44a2@nixpkgs.nixlore.dev>
In-Reply-To: <210880@nixpkgs.nixlore.dev>
References: <210880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210880/commits/7e09121c44a20f0e881210d65ed6b8a460c89460
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
index 3c9aa377d770..e15640c88281 100644
--- a/pkgs/servers/web-apps/wordpress/generic.nix
+++ b/pkgs/servers/web-apps/wordpress/generic.nix
@@ -10,8 +10,12 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/wordpress
     cp -r . $out/share/wordpress
+
+    runHook postInstall
   '';
 
   passthru.tests = {
