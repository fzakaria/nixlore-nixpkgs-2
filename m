From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] support sudo attr on darwin
Date: Wed, 26 May 2021 19:48:44 +0000
Message-ID: <124536.patch.149b342db110@nixpkgs.nixlore.dev>
In-Reply-To: <124536@nixpkgs.nixlore.dev>
References: <124536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124536/commits/149b342db110f36f462c58ebd3cc3eefdc968aa7
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sudo package isn't marked as working on darwin. (It does actually
build, but it is useless.) This weirds the packaging ergonomics around
anything that needs sudo as an input.
---
 pkgs/top-level/all-packages.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e16fabaf5be7..3bb53f2fdbd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8750,7 +8750,12 @@ in
 
   subsurface = libsForQt514.callPackage ../applications/misc/subsurface { };
 
-  sudo = callPackage ../tools/security/sudo { };
+  sudo = if stdenv.isDarwin
+    then runCommand "impure-native-darwin-sudo" { } ''
+      mkdir -p $out/bin
+      ln -s /usr/bin/sudo $out/bin/sudo
+      ln -s /usr/sbin/visudo $out/bin/visudo
+    '' else callPackage ../tools/security/sudo { };
 
   suidChroot = callPackage ../tools/system/suid-chroot { };
 
