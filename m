From: "Alexander Krimm" <alex@wirew0rm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scenic-view: use a jdk with bundled openjfx
Date: Thu, 22 Jun 2023 22:10:42 +0000
Message-ID: <239254.patch.d02a90fd173f@nixpkgs.nixlore.dev>
In-Reply-To: <239254@nixpkgs.nixlore.dev>
References: <239254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239254/commits/d02a90fd173f4076412432fd3ef8fadacd7b1945
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to be the default but got changed in #206643 / ce6bc62
to reduce the closure of non javafx java apps. Additionally 1caf19b
removed webkit support which is also required for scenic-view and
therefore explicitly enabled.
---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ecff14adfb66..1eb95527316c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19863,7 +19863,12 @@ with pkgs;
     jre = jre.override { enableJavaFX = true; };
   };
 
-  scenic-view = callPackage ../development/tools/scenic-view { jdk = jdk11; };
+  scenic-view = callPackage ../development/tools/scenic-view {
+    jdk = jdk.override {
+      enableJavaFX = true;
+      openjfx = openjfx.override { withWebKit = true; };
+    };
+  };
 
   shncpd = callPackage ../tools/networking/shncpd { };
 
