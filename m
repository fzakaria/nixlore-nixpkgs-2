From: "Wael M. Nasreddine" <wael@keeptruckin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk11: fix the share/man symlink on darwin
Date: Fri, 13 Aug 2021 19:02:30 +0000
Message-ID: <133806.patch.8dcfd8f20a77@nixpkgs.nixlore.dev>
In-Reply-To: <133806@nixpkgs.nixlore.dev>
References: <133806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133806/commits/8dcfd8f20a77b5a9369de6ed690ebdd44175fc89
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/darwin/11.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/darwin/11.nix b/pkgs/development/compilers/openjdk/darwin/11.nix
index ae045ddfdba0..0b158a169321 100644
--- a/pkgs/development/compilers/openjdk/darwin/11.nix
+++ b/pkgs/development/compilers/openjdk/darwin/11.nix
@@ -65,6 +65,12 @@ let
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
