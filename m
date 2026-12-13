From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pantheon.elementary-mail: 8.0.1 -> 8.0.2
Date: Sun, 13 Dec 2026 09:23:50 +0000
Message-ID: <601757.patch.79bd662b2e5f@nixpkgs.nixlore.dev>
In-Reply-To: <601757@nixpkgs.nixlore.dev>
References: <601757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601757/commits/79bd662b2e5f28add1dcb4e0ed120fbbb9d6584b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/mail/compare/8.0.1...8.0.2
---
 .../pantheon/apps/elementary-mail/default.nix    | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
index 237b485c7bfb..e0863bdad4e3 100644
--- a/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-mail/default.nix
@@ -2,14 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   pkg-config,
   meson,
   ninja,
   vala,
   gtk3,
-  libxml2,
   libhandy,
   libportal-gtk3,
   webkitgtk_4_1,
@@ -25,26 +23,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "elementary-mail";
-  version = "8.0.1";
+  version = "8.0.2";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "mail";
     tag = finalAttrs.version;
-    hash = "sha256-6DY8pJXPXz6uaBKR/qLxYpAQfpzlzi/wtj1douhSjpQ=";
+    hash = "sha256-aBkWfyTA/euI5Ywoj9AuBOH1LakU8gkHnh4tRiVQmkk=";
   };
 
-  patches = [
-    # Adapt to libcamel API changes in 3.57.1
-    # https://github.com/elementary/mail/pull/1023
-    (fetchpatch {
-      url = "https://github.com/elementary/mail/commit/8cb5bb87ceca9000c2a556bafeb059b9f1cbf2f1.patch";
-      hash = "sha256-NFZVvKJyPTV+lRcefTIgm2jOmCfrY+TlawDYzGTBd7Y=";
-    })
-  ];
-
   nativeBuildInputs = [
-    libxml2
     meson
     ninja
     pkg-config
