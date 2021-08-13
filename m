From: "Wael M. Nasreddine" <wael@keeptruckin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk11: fix the share/man symlink on darwin
Date: Fri, 13 Aug 2021 20:21:07 +0000
Message-ID: <133814.patch.0088f5fa6d82@nixpkgs.nixlore.dev>
In-Reply-To: <133814@nixpkgs.nixlore.dev>
References: <133814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133814/commits/0088f5fa6d823db4815981f9b904584d87ad2171
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8dcfd8f20a77b5a9369de6ed690ebdd44175fc89)
---
 pkgs/development/compilers/openjdk/darwin/11.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/darwin/11.nix b/pkgs/development/compilers/openjdk/darwin/11.nix
index 6bcd79b274be..f08ea73f5630 100644
--- a/pkgs/development/compilers/openjdk/darwin/11.nix
+++ b/pkgs/development/compilers/openjdk/darwin/11.nix
@@ -49,6 +49,12 @@ let
       EOF
     '';
 
+    # fixupPhase is moving the man to share/man which breaks it because it's a
+    # relative symlink.
+    postFixup = ''
+      ln -nsf ../zulu-11.jdk/Contents/Home/man $out/share/man
+    '';
+
     passthru = {
       home = jdk;
     };
