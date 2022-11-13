From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/78] flutter.mkFlutterApp: Add Git to nativeBuildInputs
Date: Sun, 13 Nov 2022 13:25:58 +0000
Message-ID: <201027.patch.30caca083912@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/30caca083912d28bcb9cd6f62e505a59afc9cf5d
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deterministic Git script depends on it.
---
 pkgs/build-support/flutter/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index d63be4d061a4..c0065d03226b 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -4,6 +4,7 @@
 , llvmPackages_13
 , cacert
 , flutter
+, git
 }:
 
 # absolutely no mac support for now
@@ -22,6 +23,7 @@ let
 
     nativeBuildInputs = [
       flutter
+      git
       nukeReferences
     ];
 
