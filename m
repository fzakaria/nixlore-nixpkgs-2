From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] authenticator: hopefully fix crash
Date: Sun, 02 May 2021 22:48:29 +0000
Message-ID: <121542.patch.96567bb1ff10@nixpkgs.nixlore.dev>
In-Reply-To: <121542@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542/commits/96567bb1ff10f66a96dce9e6b6517ae8db8e5310
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/authenticator/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
index 511feccbdc55..46b61720d0a3 100644
--- a/pkgs/applications/misc/authenticator/default.nix
+++ b/pkgs/applications/misc/authenticator/default.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
       ];
     }))
 
-    gst_all_1.gst-plugins-bad
+    (gst_all_1.gst-plugins-bad.override { enableZbar = true; })
     gtk4
     libadwaita
     openssl
