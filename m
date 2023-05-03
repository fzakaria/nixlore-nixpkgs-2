From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pantheon.elementary-mail: 7.0.1 -> 7.1.0
Date: Wed, 03 May 2023 02:13:44 +0000
Message-ID: <229575.patch.82028e1302d9@nixpkgs.nixlore.dev>
In-Reply-To: <229575@nixpkgs.nixlore.dev>
References: <229575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229575/commits/82028e1302d913a0066dea00717de3dc9c5b2141
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/mail/releases/tag/7.1.0
---
 .../pantheon/apps/elementary-mail/default.nix      | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
index a9a98ad8e6f5..40eec233f662 100644
--- a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , nix-update-script
 , pkg-config
 , meson
@@ -22,24 +21,15 @@
 
 stdenv.mkDerivation rec {
   pname = "elementary-mail";
-  version = "7.0.1";
+  version = "7.1.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "mail";
     rev = version;
-    sha256 = "sha256-IY+ml/ftLSk0A3Emi0ZL2wxIDIngNU6QKbHErRAaaMA=";
+    sha256 = "sha256-dvDlvn8KvFmiP/NClRtHNEs5gPTUjlzgTYmgIaCfoLw=";
   };
 
-  patches = [
-    # MessageListItem: avoid crashing on empty Mime
-    # https://github.com/elementary/mail/pull/828
-    (fetchpatch {
-      url = "https://github.com/elementary/mail/commit/7cb412dee4cc8c0bfab55057c47d5ecce6918788.patch";
-      sha256 = "sha256-7rYvgFeVmV/rVYzC/xt/lioRlveM0d8ORqZdMYkm/d4=";
-    })
-  ];
-
   nativeBuildInputs = [
     libxml2
     meson
