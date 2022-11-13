From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] flutter.mkFlutterApp: Use wrapped Flutter package during build
Date: Sun, 13 Nov 2022 20:34:48 +0000
Message-ID: <201075.patch.b180cb467bbf@nixpkgs.nixlore.dev>
In-Reply-To: <201075@nixpkgs.nixlore.dev>
References: <201075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201075/commits/b180cb467bbf3b4ec8f8f488647753081f3af72a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures that all runtime dependencies are supplied.
---
 pkgs/build-support/flutter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 691b2c5c6e60..64017e2bd657 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -45,7 +45,7 @@ let
   getAttrsOrNull = names: attrs: lib.genAttrs names (name: if attrs ? ${name} then attrs.${name} else null);
   flutterDeps = [
     # flutter deps
-    flutter.unwrapped
+    flutter.wrapped
     bash
     curl
     flutter.dart
