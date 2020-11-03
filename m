From: "Yury Bulka" <setthemfree@privacyrequired.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser-bundle-bin: mark as broken
Date: Tue, 03 Nov 2020 13:29:22 +0000
Message-ID: <102628.patch.e26e810f8658@nixpkgs.nixlore.dev>
In-Reply-To: <102628@nixpkgs.nixlore.dev>
References: <102628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102628/commits/e26e810f8658008d537c4469a15f3490ad29a27e
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NoScript is missing / broken; Highest Security Level doesn't disable
JavaScript.

See issue #83096 for more info.

(cherry picked from commit 968348bd188315597c94e40b19442b45b2da4ec5)
---
 .../networking/browsers/tor-browser-bundle-bin/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
index 70b11a642c94..c947727d2d6e 100644
--- a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
@@ -410,5 +410,6 @@ stdenv.mkDerivation rec {
     # the compound is "libre" in a strict sense (some components place certain
     # restrictions on redistribution), it's free enough for our purposes.
     license = licenses.free;
+    broken = true;
   };
 }
