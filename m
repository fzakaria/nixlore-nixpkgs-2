From: =?utf-8?q?Sebasti=C3=A1n_Zaffarano?= <sebas@zaffarano.com.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow overriding features
Date: Wed, 22 Feb 2023 11:12:38 +0000
Message-ID: <217667.patch.87ffe8dd8836@nixpkgs.nixlore.dev>
In-Reply-To: <217667@nixpkgs.nixlore.dev>
References: <217667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217667/commits/87ffe8dd8836dd3fb388a920be3657ce87070ee7
X-GitHub-Login: szaffarano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-credential-keepassxc/default.nix               | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/version-management/git-credential-keepassxc/default.nix b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
index e9b4d75bf64a..1595c470e2ab 100644
--- a/pkgs/applications/version-management/git-credential-keepassxc/default.nix
+++ b/pkgs/applications/version-management/git-credential-keepassxc/default.nix
@@ -4,6 +4,10 @@
 , fetchFromGitHub
 , DiskArbitration
 , Foundation
+, withNotification ? false
+, withYubikey ? false
+, withStrictCaller ? false
+, withAll ? false
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,6 +25,12 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = lib.optionals stdenv.isDarwin [ DiskArbitration Foundation ];
 
+  buildFeatures = []
+    ++ lib.optional withNotification "notification"
+    ++ lib.optional withYubikey "yubikey"
+    ++ lib.optional withStrictCaller "strict-caller"
+    ++ lib.optional withAll "all";
+
   meta = with lib; {
     description = "Helper that allows Git (and shell scripts) to use KeePassXC as credential store";
     longDescription = ''
