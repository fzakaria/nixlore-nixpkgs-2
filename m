From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] guile-fibers: set "GUILE_AUTO_COMPILE=0"
Date: Thu, 25 Aug 2022 03:59:59 +0000
Message-ID: <188250.patch.a54ca61266e6@nixpkgs.nixlore.dev>
In-Reply-To: <188250@nixpkgs.nixlore.dev>
References: <188250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188250/commits/a54ca61266e6e809dcb05512c2eb11e495de32f5
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-fibers/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/guile-modules/guile-fibers/default.nix b/pkgs/development/guile-modules/guile-fibers/default.nix
index a916c30a731d..3333a2902a83 100644
--- a/pkgs/development/guile-modules/guile-fibers/default.nix
+++ b/pkgs/development/guile-modules/guile-fibers/default.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-jJKA5JEHsmqQ/IKb1aNmOtoVaGKNjcgTKyo5VCiJbXM=";
   };
 
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     gettext
